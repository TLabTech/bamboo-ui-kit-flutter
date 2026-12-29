# Checkbox Group

## Overview

`TCheckBoxGroup` renders a labeled list of related checkboxes and reports the selected labels as a
`List<String>`. It owns the selection state initialized from `initialValues`.

## Features

- Group label with optional custom label style.
- Multiple selection with a single `onChanged(List<String>)` callback.
- Initial selection via `initialValues`.
- Enabled/disabled and color overrides for all items.
- Theme-aware styling.

## When to Use

- Use when the user may select multiple options from a related set.
- Use [Checkbox](check_box.md) for a single independent boolean option.
- Use [Radio Group](radio_group.md) when only one choice is allowed.
- Avoid using a checkbox group for more than roughly 7–10 options; use a searchable list instead.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TCheckBoxGroup(
  label: 'Interests',
  items: const ['News', 'Sports', 'Technology'],
  initialValues: const ['Technology'],
  onChanged: (selected) {
    // Handle selected labels
  },
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `List<String>` | required | Labels/values for each checkbox. |
| `onChanged` | `ValueChanged<List<String>>` | required | Called with the selected labels in item order. |
| `label` | `String?` | `null` | Optional group heading. |
| `labelStyle` | `TextStyle?` | `TFontBold.body(context)` | Heading style. |
| `initialValues` | `List<String>?` | `null` | Labels checked initially. |
| `activeColor` | `Color?` | theme primary | Checked color. |
| `inactiveColor` | `Color?` | theme default | Unchecked fill color. |
| `borderColor` | `Color?` | theme border | Checkbox border color. |
| `isEnabled` | `bool` | `true` | Disables all items when `false`. |

## Variants

### With initial selection

```dart
TCheckBoxGroup(
  label: 'Notifications',
  items: const ['Email', 'Push', 'SMS'],
  initialValues: const ['Email', 'Push'],
  onChanged: (values) {},
);
```

### Disabled group

```dart
TCheckBoxGroup(
  label: 'Permissions',
  items: const ['Read', 'Write'],
  initialValues: const ['Read'],
  isEnabled: false,
  onChanged: (values) {},
);
```

## Behavior & States

- Tapping an item toggles its selection and calls `onChanged`.
- Selection state is internal; changing `initialValues` after construction does not reset the group
  unless the widget is recreated with a new key.
- Duplicate strings in `items` are not distinguished; use unique labels.
- When disabled, items ignore taps and use muted styling.

## Accessibility

- The group `label` is rendered as a heading; keep it descriptive.
- Item labels are read beside each checkbox; avoid icons without text.
- Make sure the selected order matches the visual order when consuming `onChanged`.

## Related Components

- [Checkbox](check_box.md) — single independent option.
- [Radio Group](radio_group.md) — single selection from a set.
- [Switch](switch.md) — immediate boolean setting.

## UI Preview

Run `example/lib/form/check_box_group_screen.dart`. No preview GIF is committed under
`doc/assets/checkbox/` yet.
