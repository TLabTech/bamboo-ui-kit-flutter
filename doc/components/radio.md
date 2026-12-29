# Radio Button

## Overview

`TRadioButton<T>` is a reusable radio option with label, description, and error text. It is
controlled by the parent through `value` and `groupValue` and is typically used inside
`TRadioGroup<T>`.

## Features

- Generic value type `T`.
- Controlled selection via `value`/`groupValue`.
- Optional `label`, `description`, and `error`.
- Disabled and error visual states.
- Theme-aware colors.

## When to Use

- Use inside [Radio Group](radio_group.md) for choosing one option from a small set.
- Use standalone when you need custom layout of radio rows.
- Use [Checkbox](check_box.md) for independent boolean options and
  [Dropdown](dropdown.md) for longer option lists.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TRadioButton<String>(
  value: 'standard',
  groupValue: selectedShipping,
  label: 'Standard shipping',
  description: 'Arrives in 3–5 days',
  onChanged: (value) {
    // Update selectedShipping in setState
  },
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `T` | required | Value represented by this option. |
| `groupValue` | `T?` | `null` | Currently selected value in the group. |
| `onChanged` | `ValueChanged<T>?` | required | Called with `value` when selected. |
| `label` | `String` | required | Primary label. |
| `description` | `String?` | `null` | Supporting text. |
| `error` | `String?` | `null` | Error text. |
| `isDisabled` | `bool` | `false` | Disables interaction. |
| `isError` | `bool` | `false` | Applies error styling. |

## Variants

### Selected option with description

```dart
TRadioButton<String>(
  value: 'express',
  groupValue: 'express',
  label: 'Express shipping',
  description: 'Arrives tomorrow',
  onChanged: (value) {},
);
```

### Error and disabled

```dart
TRadioButton<String>(
  value: 'pickup',
  groupValue: selectedShipping,
  label: 'Store pickup',
  error: 'Not available at this store',
  isError: true,
  isDisabled: true,
  onChanged: (value) {},
);
```

## Behavior & States

- Selection is controlled: tapping calls `onChanged(value)` but the visual state changes only when
  the parent updates `groupValue`.
- `isDisabled: true` ignores taps and uses muted styling.
- `isError: true` applies error styling; provide `error` text for clarity.

## Accessibility

- `label` and `description` are read as text; keep them descriptive.
- Wrap standalone radio rows in a `Semantics` group if they are part of a logical set.
- Do not rely on color alone for error state; always include `error` text.
- Maintain a comfortable tap target across the row.

## Related Components

- [Radio Group](radio_group.md) — lays out and manages a set of radio options.
- [Checkbox](check_box.md) — independent booleans.
- [Dropdown](dropdown.md) — long option lists.

## UI Preview

Run `example/lib/form/radio_screen.dart`. No preview GIF is committed under
`doc/assets/radio/` yet.
