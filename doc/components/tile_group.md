# Tile Group

## Overview

`TGroupTile<T>` stacks `TTile<T>` rows inside a shared rounded container with optional title,
shared border, and optional radio selection managed by the group.

## Features

- Groups multiple `TTile<T>` widgets with shared background/border and rounded corners.
- Optional group `title`.
- Optional radio selection (`enableRadio`, `initialValue`, `onChanged`).
- Enabled/disabled group styling.
- Preserves individual tile `onPress` callbacks.

## When to Use

- Use for settings groups, selectable option lists, or related rows that should appear as one
  bordered block.
- Use [Tile](tile.md) for a single standalone row.
- Use [Radio Group](radio_group.md) when options are purely text radios without tile layouts.
- Use [Accordion](accordion.md) for expandable groups.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TGroupTile<String>(
  title: 'Shipping speed',
  initialValue: 'standard',
  enableRadio: true,
  tiles: const [
    TTile<String>(title: 'Standard', subtitle: '3–5 business days', value: 'standard'),
    TTile<String>(title: 'Express', subtitle: '1–2 business days', value: 'express'),
  ],
  onChanged: (value) {
    // Handle selected value
  },
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tiles` | `List<TTile<T>>` | required | Rows rendered inside the group. |
| `title` | `String?` | `null` | Optional heading above the group. |
| `backgroundColor` | `Color?` | `theme.background` | Container background when enabled. |
| `borderColor` | `Color?` | `theme.border` | Container border color. |
| `enable` | `bool` | `true` | Enables/disables the group appearance and styling. |
| `enableBorder` | `bool` | `true` | Toggles the border around the group. |
| `enableRadio` | `bool` | `false` | Shows radio indicators and manages selection. |
| `initialValue` | `T?` | `null` | Initially selected tile value when `enableRadio` is true. |
| `onChanged` | `ValueChanged<T?>?` | `null` | Called with the selected tile value. |

## Variants

### Radio list

```dart
TGroupTile<String>(
  title: 'Plan',
  enableRadio: true,
  initialValue: 'pro',
  tiles: const [
    TTile<String>(title: 'Free', value: 'free'),
    TTile<String>(title: 'Pro', value: 'pro'),
  ],
  onChanged: (value) {},
);
```

### Action rows without radio

```dart
TGroupTile<String>(
  title: 'Account',
  tiles: [
    TTile<String>(title: 'Profile', onPress: () {}),
    TTile<String>(title: 'Security', onPress: () {}),
  ],
);
```

### Disabled group

```dart
TGroupTile<String>(
  title: 'Organization',
  enable: false,
  tiles: const [
    TTile<String>(title: 'Members'),
    TTile<String>(title: 'Billing'),
  ],
);
```

## Behavior & States

- Selection state is internal, initialized from `initialValue`; tapping a tile with radio enabled
  updates the selection and calls `onChanged`.
- `onChanged` emits the selected tile's `value` (nullable type on the callback).
- Individual tiles keep their own `onPress` callbacks; the group wraps each tile with a tap handler.
- When `enableRadio` is true, the group copies each tile with `showRadio: true` and the group's
  selection state.
- Disabled groups use the muted background color; visual border can be toggled with `enableBorder`.

## Accessibility

- Provide a `title` for the group when displayed as a form field set.
- Radio selection is visual; pair with clear title/subtitle text for each tile.
- Ensure tile `onPress` actions remain reachable and labeled.

## Related Components

- [Tile](tile.md) — individual row API and states.
- [Radio Group](radio_group.md) — text-only radio sets.
- [Checkbox Group](check_box_group.md) — multi-select option sets.

## UI Preview

Run `example/lib/tile/tile_group_screen.dart`. No preview GIF is committed under
`doc/assets/tile/` yet.
