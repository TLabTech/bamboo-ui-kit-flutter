# Bamboo UI Kit Documentation

Guidelines for using **and** contributing to `flutter_bamboo_ui_kit` (Bamboo Design System).
Everything here targets `0.1.0-dev.1`+ (built on `material_ui`, Dart `^3.13.0`, Flutter `>=3.47.0`).

## Read This First (humans and AI)

1. **Do not use `package:flutter/material.dart` alongside Bamboo widgets.** Import
   `package:material_ui/material_ui.dart` for `MaterialApp`, `Scaffold`, `Icons`, `Colors`, etc.
   If a third-party package still uses `flutter/material`, wrap its subtree in a
   `MaterialThemeBridge` (snippet in the repository `README.md`).
2. **Wrap the app** with `BlocProvider<TThemeManager>` + `TThemeProvider`, then pass
   `theme.themeData` to the `material_ui` `MaterialApp`. See [Theme setup](guides/theme-setup.md).
3. **Theme tokens only**: use `TThemeProvider.of(context)` / `theme.*` for colors, and
   `TFontRegular.*` / `TFontBold.*` for text. Do not hardcode hex colors or `TextStyle` sizes.
4. **Spacing**: use the 8px scale `4, 8, 16, 24, 32, 48`.
5. **Import** components from `package:flutter_bamboo_ui_kit/core.dart`.
6. **Check the component page** for its API table, variants, states, and accessibility notes before
   generating code. Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
   `TThemeProvider.of(context)` unless the snippet declares them.

## Component Chooser

| Need | Use | Doc |
| --- | --- | --- |
| Primary/secondary/destructive action | `TButtonPrimary` / `.Secondary` / `.Destructive` | [button.md](components/button.md) |
| Low-emphasis or icon action | `TButtonOutline` / `.Ghost` / `.icon` | [button.md](components/button.md) |
| Text input (plain/email/password/multiline) | `TTextField` variants | [textfield.md](components/textfield.md) |
| Single boolean option | `TCheckBox` / `TSwitch` | [check_box.md](components/check_box.md), [switch.md](components/switch.md) |
| Multiple choices | `TCheckBoxGroup` | [check_box_group.md](components/check_box_group.md) |
| One choice from options | `TRadioGroup` / `TRadioButton` | [radio_group.md](components/radio_group.md), [radio.md](components/radio.md) |
| Pick one from a list (simple/search) | `TDropdown<T>` / `TDropdownSearch<T>` | [dropdown.md](components/dropdown.md) |
| Numeric slider 0..1 | `TSlider` | [slider.md](components/slider.md) |
| Screen app bar / page header | `THeader` variants | [header.md](components/header.md) |
| Bottom tab navigation | `TBottomNavigation` | [bottom_navigation.md](components/bottom_navigation.md) |
| Hierarchical location trail | `TBreadcrumbs` | [breadcrumbs.md](components/breadcrumbs.md) |
| Horizontal section tabs | `TTabs` | [tab.md](components/tab.md) |
| Multi-step progress | `TStepper` | [stepper.md](components/stepper.md) |
| Section heading with action/icon | `TTitleSection` | [title_section.md](components/title_section.md) |
| Status tag/label | `TBadge` variants | [badge.md](components/badge.md) |
| Inline notification | `TAlert` variants | [alert.md](components/alert.md) |
| Modal confirmation | `TDialog` | [dialog.md](components/dialog.md) |
| Progress indicator | `TProgress` / `.circular` | [progress.md](components/progress.md) |
| Expand/collapse details | `TAccordion` | [accordion.md](components/accordion.md) |
| User/avatar image or initials | `TAvatar` | [avatar.md](components/avatar.md) |
| Settings/list row | `TTile<T>` / `TGroupTile<T>` | [tile.md](components/tile.md), [tile_group.md](components/tile_group.md) |
| Charts | `TLineChart`, `TLineAreaChart`, `TBarChart`, `TGroupBarChart`, `TPieChart`, `TDoughnutChart` | [chart.md](components/chart.md) |
| Date/range picker with events | `TCalendar` | [calendar.md](components/calendar.md) |
| Decorative container helper | `TContainerWBoxDecoration` | `lib/src/fondation/container/container.dart` |

## Foundation & Guides

- [Design overview](DESIGN.md)
- [Colors](foundation/colors.md)
- [Typography](foundation/typography.md)
- [Spacing](foundation/spacing.md)
- [Shadows](foundation/shadows.md)
- [Theme setup](guides/theme-setup.md)
- [Interaction patterns](guides/interaction-patterns.md)
- [Best practices](guides/best-practices.md)

## Component Docs

All component pages live in [`components/`](components/). Use
[`component_template.md`](components/component_template.md) as the required structure:
Overview, Features, When to Use, Import, Usage Example, API table, Variants, Behavior & States,
Accessibility, Related Components, UI Preview.

### Documentation/Code Sync Checklist (contributors)

When adding or changing a component:

- [ ] Update `lib/src/...` and export it from `lib/core.dart` / `lib/widgets/...` if needed.
- [ ] Document every public constructor and parameter in the component `## API` table.
- [ ] Add/update a runnable-looking usage snippet and variant list.
- [ ] Add a widget test under `test/` covering render + main interaction/state.
- [ ] Add/update the matching screen under `example/lib/` when useful for manual QA.
- [ ] Keep `doc/DESIGN.md` component index and `doc/llms.txt` in sync.
- [ ] Update `CHANGELOG.md` (note breaking changes explicitly for a `0.1.0-dev.x` release).
- [ ] Run `fvm flutter analyze lib test` and `fvm flutter test`; run `example` tests when example changes.
- [ ] Replace preview placeholders with real GIFs under `doc/assets/<component>/` if assets are available.

## AI Usage Contract

When an AI assistant uses this kit:

1. Prefer `core.dart` exports and the exact parameter names in each component's `## API` table.
2. Never invent helper classes or theme tokens; check [foundation docs](foundation/) and source links.
3. Respect `material_ui` imports and the `TThemeManager`/`TThemeProvider` setup.
4. For dependency updates, audit in a temporary copy first (changelog breaking changes, `pub get`,
   `analyze`, `test`, debug APK build) before changing tracked lockfiles.
5. Treat `graphify-out/` as generated knowledge-graph artifacts: read them for navigation, but do
   not commit unrelated dirty graph files.

[`llms.txt`](llms.txt) is a compact, LLM-friendly index of this documentation set.
