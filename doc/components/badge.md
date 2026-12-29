# Badge

## Overview

`TBadge` is a compact label for statuses, categories, counts, or metadata. Named constructors map
to the design system's semantic styles.

## Features

- Variants: raw, primary, secondary, outline, destructive, and general.
- Optional leading widget (icon or dot).
- Configurable corner radius and color overrides.
- Theme-aware colors via `TThemeManager` and `TFontRegular`.

## When to Use

- Use for short labels such as "New", "Pending", "Draft", or "3 items".
- Use `TBadge.destructive` for warnings/errors and `TBadge.outline` for neutral metadata.
- Avoid using a badge as a button; pair it with a real action control if it must be tappable.
- Avoid long sentences inside a badge; use [TAlert](alert.md) for messages.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TBadge.primary(
  label: 'Approved',
  leading: const Icon(Icons.check, size: 10),
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `String` | required | Text shown inside the badge. |
| `leading` | `Widget?` | `null` | Optional widget before the label. |
| `backgroundColor` | `Color?` | variant color | Background color override (raw constructor). |
| `textColor` | `Color?` | variant color | Label color override. |
| `borderColor` | `Color?` | variant color | Border color override. |
| `radius` | `double` | `8` | Corner radius. |

Named constructors:

- `TBadge(...)` — raw style; supply any colors you need.
- `TBadge.primary(...)` — primary emphasis.
- `TBadge.secondary(...)` — secondary emphasis.
- `TBadge.outline(...)` — outlined metadata; accepts `textColor`/`borderColor`.
- `TBadge.destructive(...)` — error/warning emphasis.
- `TBadge.general(...)` — general metadata.

## Variants

### Secondary

```dart
TBadge.secondary(label: 'In review');
```

### Outline

```dart
TBadge.outline(label: 'Draft');
```

### Destructive

```dart
TBadge.destructive(label: 'Overdue');
```

### General

```dart
TBadge.general(label: 'Beta');
```

### Custom colors and radius

```dart
TBadge(
  label: 'Custom',
  backgroundColor: theme.accent,
  textColor: theme.accentForeground,
  borderColor: theme.border,
  radius: 12,
);
```

### Leading icon

```dart
TBadge(
  label: 'GA approval',
  leading: Icon(Icons.check, size: 10),
  backgroundColor: theme.warningForeground,
  textColor: theme.warning,
  borderColor: theme.warning,
);
```

## Behavior & States

- **Static**: non-interactive; the parent handles any tap behavior.
- **Intrinsic width**: sizes to its label and leading widget; wrap or constrain it in Row layouts.
- **Semantic style**: named constructors map to theme tokens and do not respond to disabled state.

## Accessibility

- The label is read by screen readers; keep it descriptive ("Overdue", not just "!").
- Pair the leading icon with meaningful label text; icons are not labeled by the badge itself.
- Check contrast when overriding `backgroundColor`/`textColor` manually.

## Related Components

- [Alert](alert.md) — inline messages and notifications.
- [Button](button.md) — interactive actions.
- [Avatar](avatar.md) — user imagery with notification counts.
- [Tile](tile.md) — list rows that may display value text or trailing badges.

## UI Preview

Run `example/lib/data_presentation/badge_screen.dart`. No preview GIF is committed under
`doc/assets/badge/` yet.
