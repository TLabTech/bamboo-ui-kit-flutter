# Alert

## Overview

`TAlert` is an inline notification banner for contextual messages such as success, warning, or
information. It is static UI and does not dismiss itself.

## Features

- Built-in variants: raw, primary, destructive, and info.
- Optional subtitle and custom icon.
- Theme-aware title, subtitle, border, and background colors.
- Style overrides for one-off cases.

## When to Use

- Use inline on a form or screen when the message relates to nearby content.
- Use `TAlert.destructive` for errors and `TAlert.info` for neutral guidance.
- Avoid using an alert for blocking confirmations; use [TDialog](dialog.md) instead.
- Avoid stacking many alerts; prefer a single summary where possible.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TAlert.destructive(
  title: 'Could not save changes',
  subtitle: 'Check your connection and try again.',
  icon: const Icon(Icons.error_outline),
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | required | Main message. |
| `subtitle` | `String?` | `null` | Supporting detail line. |
| `icon` | `Widget?` | info icon | Leading icon; defaults to the bundled info SVG tinted to the variant color. |
| `titleStyle` | `TextStyle?` | `TFontRegular.body(context)` | Custom title style. |
| `subtitleStyle` | `TextStyle?` | `TFontRegular.footNote(context)` | Custom subtitle style. |
| `titleColor` | `Color?` | variant color | Override title/icon color (raw constructor only). |
| `subtitleColor` | `Color?` | variant color | Override subtitle color (raw constructor only). |
| `borderColor` | `Color?` | variant border | Override border color (raw constructor only). |
| `backgroundColor` | `Color?` | variant background | Override background color (raw constructor only). |

Named constructors:

- `TAlert(...)` — raw variant using theme foreground/border/muted tokens or your overrides.
- `TAlert.primary(...)` — primary emphasis, typically success/positive confirmation.
- `TAlert.destructive(...)` — error/destructive emphasis.
- `TAlert.info(...)` — informational emphasis.

## Variants

### Primary

```dart
TAlert.primary(
  title: 'Saved',
  subtitle: 'Your changes are now live.',
);
```

### Destructive

```dart
TAlert.destructive(
  title: 'Error',
  subtitle: 'There was a problem processing your request.',
);
```

### Info

```dart
TAlert.info(
  title: 'Note',
  subtitle: 'This is additional information.',
);
```

### Custom raw alert

```dart
TAlert(
  title: 'Heads up',
  subtitle: 'Custom icon and token-based colors.',
  icon: Icon(Icons.star, color: theme.primary),
  titleColor: theme.primary,
  subtitleColor: theme.mutedForeground,
  borderColor: theme.border,
  backgroundColor: theme.muted,
);
```

## Behavior & States

- **Static**: stays visible until the parent removes it; no close button.
- **Variant**: `TAlert.primary`/`.destructive`/`.info` set colors from `TTheme` tokens.
- **Long content**: text wraps inside the available width; keep messages short.
- **Error state**: represent with `TAlert.destructive` and clear language.

## Accessibility

- The default icon is decorative; the `title`/`subtitle` carry the message, so keep them
  understandable without color.
- Do not use color alone to communicate severity; include explicit wording ("Error", "Saved").
- For urgent changes, announce them with a semantics live-region in the app if needed.

## Related Components

- [Badge](badge.md) — compact status labels.
- [Dialog](dialog.md) — blocking confirmations and destructive actions.
- [Progress](progress.md) — loading indicators shown alongside status messages.

## UI Preview

Run `example/lib/feedback/alert_screen.dart`. No preview GIF is committed under
`doc/assets/alert/` yet.
