# Radio Group

## Overview

`TRadioGroup<T>` displays a labeled vertical group of `TRadioButton<T>` options for single-choice
selection. Selection is controlled by the parent via `selectedValue` and `onChanged`.

## Features

- Generic value type `T` with parallel `values` and `items` lists.
- Optional group label and custom label style.
- Controlled selection (parent owns the selected value).
- Theme-aware label typography.

## When to Use

- Use when the user must choose exactly one option from a short, visible list.
- Use [Radio Button](radio.md) directly for custom layouts.
- Use [Checkbox Group](check_box_group.md) for multiple selections.
- Use [Dropdown](dropdown.md) when there are many options.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TRadioGroup<String>(
  label: 'Plan',
  values: const ['free', 'pro', 'enterprise'],
  items: const ['Free', 'Pro', 'Enterprise'],
  selectedValue: selectedPlan,
  onChanged: (value) {
    setState(() => selectedPlan = value);
  },
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `values` | `List<T>` | required | Values emitted for each option. |
| `items` | `List<String>` | required | Visible labels; must align by index with `values`. |
| `selectedValue` | `T?` | required | Currently selected value (nullable). |
| `onChanged` | `ValueChanged<T>` | required | Called with the selected value. |
| `label` | `String?` | `null` | Optional group heading. |
| `labelStyle` | `TextStyle?` | `TFontBold.body(context)` | Heading style. |

## Variants

### With pre-selected value

```dart
TRadioGroup<String>(
  label: 'Notifications',
  values: const ['all', 'mentions', 'none'],
  items: const ['All activity', 'Mentions only', 'Nothing'],
  selectedValue: 'mentions',
  onChanged: (value) {},
);
```

### Custom label style

```dart
TRadioGroup<int>(
  label: 'Quantity',
  labelStyle: TFontBold.title3(context),
  values: const [1, 2, 3],
  items: const ['1 item', '2 items', '3 items'],
  selectedValue: 1,
  onChanged: (value) {},
);
```

## Behavior & States

- The group renders one `TRadioButton<T>` per index, pairing `values[i]` with `items[i]`.
- `selectedValue` is fully controlled: update it in the parent's `setState`/state management for
  the selection to change.
- Keep `values.length == items.length`; mismatches cause index errors.
- Rows have 4px vertical spacing.

## Accessibility

- Provide a `label` for the group when used in forms.
- Individual radio labels come from `items`; keep them short and unique.
- Because the group is controlled, make sure selection changes are announced through state updates
  in the parent.

## Related Components

- [Radio Button](radio.md) — individual radio with description/error support.
- [Dropdown](dropdown.md) — compact selection for long lists.
- [Checkbox Group](check_box_group.md) — multiple selections.

## UI Preview

Run `example/lib/form/radio_group_screen.dart`. No preview GIF is committed under
`doc/assets/radio/` yet.
