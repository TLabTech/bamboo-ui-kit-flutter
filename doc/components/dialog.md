# Dialog

## Overview

`TDialog` is a themed `AlertDialog` for confirmations and short decisions. It supports horizontal or
vertical action layout.

## Features

- Title and content text.
- Positive and negative actions with configurable labels.
- Horizontal (`Axis.horizontal`) or vertical (`Axis.vertical`) action layout.
- Theme-aware background and text colors.
- Rounded 12px dialog shape.

## When to Use

- Use for destructive confirmations ("Delete item?") and short blocking decisions.
- Avoid using a dialog for long forms or informational content that can live inline.
- For non-blocking feedback, use [TAlert](alert.md) or a snackbar outside the kit.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
showDialog<void>(
  context: context,
  builder: (_) => TDialog(
    title: 'Delete item?',
    content: 'This action cannot be undone.',
    direction: Axis.horizontal,
    buttonPositive: 'Delete',
    buttonNegative: 'Cancel',
    onPositivePressed: () {
      Navigator.of(context).pop();
    },
    onNegativePressed: () {
      Navigator.of(context).pop();
    },
  ),
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | required | Dialog heading. |
| `content` | `String` | required | Dialog body text. |
| `direction` | `Axis` | required | `Axis.horizontal` (actions side by side) or `Axis.vertical` (stacked). |
| `onPositivePressed` | `VoidCallback` | required | Positive action callback. |
| `onNegativePressed` | `VoidCallback` | required | Negative action callback. |
| `buttonPositive` | `String` | `'Yes'` | Positive button label. |
| `buttonNegative` | `String` | `'Cancel'` | Negative button label. |
| `backgroundColor` | `Color?` | `theme.background` | Dialog background override. |

## Variants

### Vertical actions

```dart
showDialog<void>(
  context: context,
  builder: (_) => TDialog(
    title: 'Discard draft?',
    content: 'Your changes will not be saved.',
    direction: Axis.vertical,
    buttonPositive: 'Discard',
    buttonNegative: 'Keep editing',
    onPositivePressed: () => Navigator.of(context).pop(),
    onNegativePressed: () => Navigator.of(context).pop(),
  ),
);
```

## Behavior & States

- `TDialog` does not dismiss itself; callbacks must call `Navigator.pop` (or run the action first).
- The dialog width is 80% of screen width (`MediaQuery.size.width * 0.8`).
- Horizontal actions align to the end; vertical actions stack the buttons.
- No built-in loading/disabled state; close the dialog or manage state in the caller if the action
  is asynchronous.

## Accessibility

- Always provide a clear `title` and `content`; screen readers announce them in order.
- Use action-specific button labels ("Delete", "Keep editing") instead of generic "Yes"/"No" where
  possible.
- Ensure the negative action is reachable via back/escape (`Navigator.maybePop`) on platforms that
  expect it.

## Related Components

- [Button](button.md) — buttons used for standard actions.
- [Alert](alert.md) — inline non-blocking feedback.
- [Header](header.md) — page navigation around dialogs.

## UI Preview

Run `example/lib/overlay/dialog_screen.dart`. No preview GIF is committed under
`doc/assets/dialog/` yet.
