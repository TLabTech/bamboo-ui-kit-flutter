#!/usr/bin/env sh
#
# Mirror this repository's branches and tags from GitLab to GitHub.
#
# Same work as the `mirror_to_github` CI job, runnable by hand when CI is
# unavailable or while a token is being verified. Requires only git.
#
# Usage:
#   GITHUB_TOKEN=github_pat_xxx tool/mirror_github.sh              # mirror now
#   GITHUB_TOKEN=github_pat_xxx tool/mirror_github.sh --check      # verify token, push nothing
#   GITHUB_TOKEN=github_pat_xxx tool/mirror_github.sh --dry-run    # show what would change
#
# The token needs "Contents: Read and write" on the GitHub repository.
#
set -eu

# Never wait for a credential prompt that nobody can answer.
GIT_TERMINAL_PROMPT="${GIT_TERMINAL_PROMPT:-0}"
export GIT_TERMINAL_PROMPT

REPO="TLabTech/bamboo-ui-kit-flutter"
REMOTE="origin"
DRY_RUN=0
CHECK_ONLY=0
MIRROR_TAGS=1

usage() {
  cat <<'EOF'
Mirror this repository's branches and tags from GitLab to GitHub.

Usage:
  GITHUB_TOKEN=github_pat_xxx tool/mirror_github.sh [options]

Options:
  -c, --check            only verify that the token may push, then exit
  -n, --dry-run          run every step but change nothing on GitHub
  -r, --remote NAME      GitLab remote to read from (default: origin)
      --repo OWNER/NAME  GitHub repository to write to
                         (default: TLabTech/bamboo-ui-kit-flutter)
      --no-tags          mirror branches only
  -h, --help             show this help

Environment:
  GITHUB_TOKEN           fine-grained PAT with "Contents: Read and write"
                         on the GitHub repository.
EOF
}

die() {
  echo "error: $*" >&2
  exit 1
}

while [ $# -gt 0 ]; do
  case "$1" in
    -c|--check)   CHECK_ONLY=1 ;;
    -n|--dry-run) DRY_RUN=1 ;;
    -r|--remote)  [ $# -ge 2 ] || die "--remote needs a value"; REMOTE="$2"; shift ;;
    --repo)       [ $# -ge 2 ] || die "--repo needs a value"; REPO="$2"; shift ;;
    --no-tags)    MIRROR_TAGS=0 ;;
    -h|--help)    usage; exit 0 ;;
    *)            echo "unknown option: $1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

[ -n "${GITHUB_TOKEN:-}" ] || die "GITHUB_TOKEN is not set.
Create a fine-grained PAT with 'Contents: Read and write' on ${REPO},
then run:  GITHUB_TOKEN=github_pat_xxx $0"

command -v git >/dev/null 2>&1 || die "git is not installed"

cd "$(git rev-parse --show-toplevel 2>/dev/null)" || die "not inside a git repository"

# A token pasted into a CI variable or a shell often carries a trailing newline;
# a newline inside the credential makes GitHub answer "Invalid username or token".
TOKEN="$(printf '%s' "$GITHUB_TOKEN" | tr -d '[:space:]')"
[ -n "$TOKEN" ] || die "GITHUB_TOKEN is empty after stripping whitespace"

case "$TOKEN" in
  github_pat_*) TOKEN_KIND="fine-grained PAT" ;;
  ghp_*)        TOKEN_KIND="classic PAT" ;;
  gho_*)        TOKEN_KIND="OAuth token" ;;
  ghs_*)        TOKEN_KIND="GitHub App token" ;;
  *)            TOKEN_KIND="unrecognised (not a GitHub token?)" ;;
esac

GITHUB_HOST="github.com/${REPO}.git"

# Never print the secret: mask the stripped value, plus any credentials that
# still end up inside a URL in a git error message.
mask() {
  sed -e "s|${TOKEN}|***|g" -e 's|://[^@/]*@|://***@|g'
}

echo "token:      $(printf '%s' "$TOKEN" | cut -c1-11)... (${#TOKEN} chars, ${TOKEN_KIND})"
echo "mirroring:  ${REMOTE} -> github.com/${REPO}"
if [ "$DRY_RUN" -eq 1 ]; then
  echo "mode:       dry run (nothing will change on GitHub)"
fi

git remote get-url "$REMOTE" >/dev/null 2>&1 \
  || die "remote '${REMOTE}' does not exist; add it with: git remote add ${REMOTE} <gitlab-url>"

# The GitHub repository is public, so a read probe proves nothing: ls-remote
# succeeds anonymously even with a bogus token. Only a write probe does, and
# --dry-run makes GitHub authorize the push without creating the ref.
LAST_ERROR=""
probe() {
  URL="https://$1@${GITHUB_HOST}"
  if OUT="$(git push --dry-run "$URL" "HEAD:refs/heads/ci-write-probe" 2>&1)"; then
    return 0
  fi
  LAST_ERROR="$(printf '%s\n' "$OUT" | mask | grep -e remote: -e fatal: -e error: -e denied | head -3 || true)"
  return 1
}

echo
echo "checking push permission"
MIRROR_URL=""
# Username forms differ by token type, so try each instead of guessing:
#   x-access-token:<PAT>   GitHub App and most PAT setups
#   oauth2:<PAT>           OAuth tokens
#   <PAT>:                 token in the username, empty password
for FORM in "x-access-token:${TOKEN}" "oauth2:${TOKEN}" "${TOKEN}:"; do
  printf '  %-32s ' "$(printf '%s' "$FORM" | mask)"
  if probe "$FORM"; then
    MIRROR_URL="https://${FORM}@${GITHUB_HOST}"
    echo "ok"
    break
  fi
  echo "rejected"
done

if [ -z "$MIRROR_URL" ]; then
  echo
  echo "GitHub refused every credential form; its last answer was:"
  if [ -n "$LAST_ERROR" ]; then
    printf '%s\n' "$LAST_ERROR" | sed 's/^/  /'
  fi
  echo
  case "$LAST_ERROR" in
    *"Invalid username or token"*|*"Authentication failed"*)
      echo "That is a 401: the token itself is not accepted."
      echo "It is expired, revoked, or was copied incompletely."
      echo "Create a new fine-grained PAT with 'Contents: Read and write' on ${REPO}."
      ;;
    *enied*|*403*)
      echo "That is a 403: the token is valid but not allowed to push."
      echo "Grant it 'Contents: Read and write' on ${REPO}, and authorize it for the"
      echo "organisation if that organisation enforces SAML single sign-on."
      ;;
    *)
      echo "Check that ${REPO} still exists and that the token has access to it."
      ;;
  esac
  exit 1
fi

if [ "$CHECK_ONLY" -eq 1 ]; then
  echo
  echo "Token can push to ${REPO}. Nothing was changed."
  exit 0
fi

# Branch tips are fetched into a private namespace rather than refs/remotes/.
# That namespace also carries refs/remotes/<remote>/HEAD, a symref pointing at
# the default branch: pushing it creates a bogus branch literally named "HEAD"
# on GitHub, and deleting it with `update-ref -d` deletes its target branch too
# (git follows symrefs), which then makes --prune try to delete that branch.
MIRROR_REFS="refs/mirror/heads"

echo
echo "fetching every branch and tag from ${REMOTE}"
git for-each-ref --format='delete %(refname)' "${MIRROR_REFS}" | git update-ref --stdin 2>/dev/null || true
git fetch --prune "$REMOTE" \
  "+refs/heads/*:${MIRROR_REFS}/*" \
  "+refs/tags/*:refs/tags/*"

BRANCHES="$(git for-each-ref --format='%(refname:short)' "${MIRROR_REFS}" | wc -l | tr -d ' ')"
TAGS="$(git for-each-ref --format='%(refname:short)' refs/tags | wc -l | tr -d ' ')"
echo "found ${BRANCHES} branch(es) and ${TAGS} tag(s)"

DRY_FLAG=""
if [ "$DRY_RUN" -eq 1 ]; then
  DRY_FLAG="--dry-run"
fi

echo
echo "pushing branches (force, stale branches pruned)"
# shellcheck disable=SC2086  # DRY_FLAG must expand to zero words when unset
git push $DRY_FLAG --force --prune "$MIRROR_URL" "+${MIRROR_REFS}/*:refs/heads/*"

if [ "$MIRROR_TAGS" -eq 1 ]; then
  echo
  echo "pushing tags (force)"
  # shellcheck disable=SC2086
  git push $DRY_FLAG --force --tags "$MIRROR_URL"
fi

# The namespace is scratch space; do not leave it behind in the local repo.
git for-each-ref --format='delete %(refname)' "${MIRROR_REFS}" | git update-ref --stdin 2>/dev/null || true

echo
if [ "$DRY_RUN" -eq 1 ]; then
  echo "Dry run finished; nothing changed on GitHub."
else
  echo "Mirrored ${BRANCHES} branch(es) and ${TAGS} tag(s) to ${REPO}."
fi
