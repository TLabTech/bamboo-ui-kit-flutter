# Tile

## Overview

`TTile<T>` is a flexible list/settings row with a title, optional subtitle, detail/value text,
prefix/suffix widgets, tap handling, and built-in radio or checkbox affordances.

## Features

- Title, subtitle, detail text, and value text/decoration.
- Prefix and suffix widgets.
- Tap handling via `onPress`.
- Optional radio selection (`showRadio`, `groupValue`, `onChanged`, `value`).
- Optional checkbox selection (`showCheckbox`, `isChecked`, `onCheckboxChanged`).
- Enabled/disabled styling with theme-aware colors.

## When to Use

- Use for settings rows, list items with trailing metadata, or a single selectable row.
- Use [Tile Group](tile_group.md) to stack tiles with shared borders and optional radio behavior.
- Use [Accordion](accordion.md) when the row expands to reveal content.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TTile<String>(
  title: 'Account security',
  subtitle: 'Password and two-factor authentication',
  prefixIcon: const Icon(Icons.lock_outline),
  suffixIcon: const Icon(Icons.chevron_right),
  onPress: () {
    // Navigate to security settings
  },
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | required | Primary row label. |
| `subtitle` | `String?` | `null` | Secondary line under the title. |
| `detail` | `String?` | `null` | Additional supporting detail. |
| `valueText` | `String?` | `null` | Trailing value text. |
| `valueStyle` | `TextStyle?` | theme default | Style for `valueText`. |
| `valueDecoration` | `BoxDecoration?` | `null` | Decoration around the trailing value. |
| `prefixIcon` | `Widget?` | `null` | Leading widget. |
| `suffixIcon` | `Widget?` | `null` | Trailing widget. |
| `titleStyle` | `TextStyle?` | theme default | Title style. |
| `subtitleStyle` | `TextStyle?` | theme default | Subtitle style. |
| `backgroundColor` | `Color?` | `theme.background` | Background when enabled. |
| `disableBackgroundColor` | `Color?` | `theme.muted` | Background when disabled. |
| `borderColor` | `Color?` | `theme.border` | Border color. |
| `borderRadius` | `BorderRadius?` | `BorderRadius.circular(8)` | Corner radius. |
| `textColor` | `Color?` | theme foreground | Text/icon color override. |
| `enable` | `bool?` | `true` | Enables tap and active styling. |
| `padding` | `EdgeInsets?` | `EdgeInsets.symmetric(horizontal: 14, vertical: 12)` | Internal padding. |
| `onPress` | `VoidCallback?` | `null` | Row tap callback. |
| `value` | `T?` | `null` | Value for radio selection. |
| `groupValue` | `T?` | `null` | Selected group value for radio. |
| `onChanged` | `ValueChanged<T>?` | `null` | Radio selection callback. |
| `showRadio` | `bool` | `false` | Shows a radio indicator. |
| `showCheckbox` | `bool` | `false` | Shows a checkbox indicator. |
| `isChecked` | `bool` | `false` | Checkbox state. |
| `onCheckboxChanged` | `ValueChanged<bool>?` | `null` | Checkbox callback. |

## Variants

### Value text

```dart
TTile<String>(
  title: 'Language',
  valueText: 'English',
  suffixIcon: const Icon(Icons.chevron_right),
  onPress: () {},
);
```

### Radio tile

```dart
TTile<String>(
  title: 'Standard',
  value: 'standard',
  groupValue: selectedShipping,
  showRadio: true,
  onChanged: (value) {
    // Update selectedShipping
  },
);
```

### Checkbox tile

```dart
TTile<String>(
  title: 'Email notifications',
  showCheckbox: true,
  isChecked: emailEnabled,
  onCheckboxChanged: (checked) {
    // Update emailEnabled
  },
);
```

### Disabled

```dart
TTile<String>(
  title: 'Archived workspace',
  enable: false,
  onPress: () {},
);
```

## Behavior & States

- Tapping calls `onPress` only when `enable == true`.
- Radio state is controlled by `groupValue`/`onChanged`; checkbox state by
  `isChecked`/`onCheckboxChanged`.
- Disabled tiles use `disableBackgroundColor` (default `theme.muted`) and block taps.
- `valueText` renders only when non-empty.

## Accessibility

- `title` is the primary label; keep it self-explanatory.
- Radio/checkbox indicators rely on `TTheme` color and shape; include state in text where critical.
- When using an icon-only `suffixIcon` as an action, ensure the whole tile's `onPress` (or a
  labeled child) communicates the action.

## Related Components

- [Tile Group](tile_group.md) — grouped tiles with shared container and optional radio selection.
- [Checkbox](check_box.md) / [Radio](radio.md) — standalone selection controls.
- [Accordion](accordion.md) — expandable detail rows.

## UI Preview

Run `example/lib/tile/tile_screen.dart`. No preview GIF is committed under `doc/assets/tile/` yet.
