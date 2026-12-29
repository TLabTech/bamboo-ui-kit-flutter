# Checkbox

## Overview

`TCheckBox` is a single boolean checkbox with optional label, description, and error text. It owns
its internal checked state, initialized from `initialValue`.

## Features

- Optional `label`, `description`, and `error` text.
- Enabled/disabled and error visual states.
- Theme-aware colors with overrides for active, inactive, and border colors.
- Calls `onChanged` when toggled.

## When to Use

- Use for independent yes/no options or accepting terms.
- Use [CheckBox Group](check_box_group.md) when multiple related choices share a group and a
  `List<String>` result.
- Use [Switch](switch.md) for immediate on/off settings rather than form submission choices.
- Use [Radio](radio.md) when only one option can be selected.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TCheckBox(
  initialValue: false,
  label: 'Accept terms and conditions',
  description: 'You can review them before continuing.',
  onChanged: (isChecked) {
    // Handle checkbox change
  },
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `initialValue` | `bool` | required | Starting checked state. |
| `onChanged` | `ValueChanged<bool>` | required | Called with the new state. |
| `label` | `String?` | `null` | Primary label beside the checkbox. |
| `description` | `String?` | `null` | Supporting text below the label. |
| `error` | `String?` | `null` | Error message shown below. |
| `isEnabled` | `bool` | `true` | Disables interaction when `false`. |
| `isError` | `bool` | `false` | Applies error styling. |
| `activeColor` | `Color?` | `theme.primary` | Checked color. |
| `inactiveColor` | `Color?` | theme default | Unchecked fill color. |
| `borderColor` | `Color?` | theme border | Checkbox border color. |

## Variants

### Error state

```dart
TCheckBox(
  initialValue: false,
  label: 'Accept terms',
  error: 'You must accept the terms to continue.',
  isError: true,
  onChanged: (value) {},
);
```

### Disabled

```dart
TCheckBox(
  initialValue: true,
  label: 'Read-only option',
  isEnabled: false,
  onChanged: (value) {},
);
```

## Behavior & States

- **Checked/unchecked**: tapping toggles internal state and calls `onChanged`.
- **Disabled**: `isEnabled: false` ignores taps and uses muted styling.
- **Error**: `isError: true` styles the control as invalid; also provide `error` text.
- The parent cannot programmatically reset the value except by changing `key` and recreating the
  widget; use `TCheckBoxGroup` with `initialValues` or a custom stateful wrapper if you need
  external control.

## Accessibility

- `label` and `description` are read as adjacent text; keep the label meaningful.
- The tappable row covers the checkbox and label area; maintain a comfortable touch target.
- Do not rely on color alone for the error state; always provide `error` text.

## Related Components

- [CheckBox Group](check_box_group.md) — multiple related choices.
- [Radio](radio.md) — single choice from a set.
- [Switch](switch.md) — immediate setting toggle.

## UI Preview

Run `example/lib/form/check_box_screen.dart`. No preview GIF is committed under
`doc/assets/checkbox/` yet.
