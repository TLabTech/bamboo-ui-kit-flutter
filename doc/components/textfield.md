# TextField

## Overview

`TTextField` is a themed text input with four constructor presets: default, password, multiline,
and email. It supports labels, hints, helper/error text, leading/action widgets, focus control, and
input formatters.

## Features

- Four presets: `TTextField`, `TTextField.password`, `TTextField.multiline`, `TTextField.email`.
- Optional `labelText`, `description`, `helperText`, `errorMessage`, and `counterText`.
- Leading and trailing `actionWidget` with press callbacks.
- Password visibility toggle (customizable icons).
- Email preset with keyboard type and optional email icon.
- Focus control (`focusNode`, `autoFocus`), read-only/enabled states, input formatters.
- Theme-aware border/focus/hint colors with overrides.

## When to Use

- Use default for single-line text, password for secrets, multiline for notes/descriptions, and
  email for email addresses.
- Prefer `TTextField` over raw `TextField` so theming and error layout stay consistent.
- Pair with [Button](button.md) for form submission and [Alert](alert.md) for form-level errors.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
class EmailFieldExample extends StatefulWidget {
  const EmailFieldExample({super.key});

  @override
  State<EmailFieldExample> createState() => _EmailFieldExampleState();
}

class _EmailFieldExampleState extends State<EmailFieldExample> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TTextField(
      labelText: 'Email address',
      hintText: 'you@example.com',
      controller: _controller,
      onChange: (value) {},
    );
  }
}
```

## API

Shared by all constructors:

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hintText` | `String` | required | Placeholder text. |
| `controller` | `TextEditingController` | required | Text controller; dispose it in your state. |
| `onChange` | `ValueChanged<String>` | required | Called as the text changes. |
| `labelText` | `String?` | `null` | Floating/field label. |
| `description` | `String?` | `null` | Supporting description below the field. |
| `helperText` | `String?` | `null` | Helper text. |
| `errorMessage` | `String?` | `null` | Validation error message. |
| `counterText` | `String?` | `null` | Character counter text. |
| `onSubmitted` | `ValueChanged<String>?` | `null` | Called on keyboard submit. |
| `onEditingComplete` | `VoidCallback?` | `null` | Called when editing completes. |
| `enabled` | `bool?` | `true` | Enables/disables the field. |
| `readOnly` | `bool` | `false` | Prevents editing when `true`. |
| `autoFocus` | `bool` | `null` | Requests focus on build. |
| `focusNode` | `FocusNode?` | `null` | External focus node. |
| `maxLines` | `int?` | `1` (multiline: unbounded) | Maximum visible lines. |
| `minLines` | `int` | `1` (multiline: `4`) | Minimum visible lines. |
| `textInputType` | `TextInputType` | `TextInputType.text` | Keyboard type. |
| `inputFormatter` | `List<TextInputFormatter>?` | `null` | Input formatters. |
| `leading` | `Widget?` | `null` | Leading widget. |
| `onLeadingPressed` | `VoidCallback?` | `null` | Called when the leading widget is tapped. |
| `actionWidget` | `Widget?` | `null` | Trailing action widget. |
| `onActionPressed` | `VoidCallback?` | `null` | Called when the action widget is tapped. |
| `enableInstantDelete` | `bool` | `false` | Clears the field when tapping the clear affordance. |
| `borderColor` | `Color?` | theme border | Default border color. |
| `focusedBorderColor` | `Color?` | `theme.primary` | Focused border color. |
| `hintColor` | `Color?` | theme muted foreground | Hint color. |
| `backgroundColor` | `Color?` | theme input | Field background. |
| `height` | `double?` | `null` | Fixed height override. |
| `obscureText` | `bool` | `false` | Obscures input (true in `.password`). |
| `showPasswordToggle` | `bool` | `true` | Shows the visibility toggle in password mode. |
| `passwordVisibilityIcon` / `passwordVisibilityOffIcon` | `Widget?` | default eye icons | Custom visibility icons. |
| `showEmailIcon` | `bool` | `true` | Shows the email icon in `.email`. |
| `emailIcon` | `Widget?` | default mail icon | Custom email icon. |

Constructor defaults:

| Constructor | `minLines` | `maxLines` | `textInputType` | `obscureText` |
| --- | --- | --- | --- | --- |
| `TTextField(...)` | 1 | 1 | `text` | `false` |
| `TTextField.password(...)` | 1 | 1 | `text` | `true` |
| `TTextField.multiline(...)` | 4 | `null` (unbounded) | `multiline` | `false` |
| `TTextField.email(...)` | 1 | 1 | `emailAddress` | `false` |

## Variants

### Password with visibility toggle

```dart
TTextField.password(
  labelText: 'Password',
  hintText: 'Enter your password',
  controller: passwordController,
  onChange: (value) {},
  showPasswordToggle: true,
);
```

### Multiline

```dart
TTextField.multiline(
  labelText: 'Notes',
  hintText: 'Write a note',
  controller: notesController,
  maxLines: 6,
  onChange: (value) {},
);
```

### Email

```dart
TTextField.email(
  hintText: 'you@example.com',
  controller: emailController,
  onChange: (value) {},
  showEmailIcon: true,
);
```

### Error and helper text

```dart
TTextField(
  hintText: 'Username',
  controller: usernameController,
  description: '3–20 characters',
  errorMessage: usernameError,
  onChange: (value) {},
);
```

## Behavior & States

- **Focused**: border uses `focusedBorderColor` (default `theme.primary`).
- **Error**: pass `errorMessage`; the field displays the validation message.
- **Disabled / read-only**: `enabled: false` or `readOnly: true`.
- **Password**: `obscureText: true` by default; tapping the toggle icon switches visibility locally.
- **Instant delete**: `enableInstantDelete: true` clears the field.
- Keep `controller` lifecycle in a `StatefulWidget`; dispose it in `dispose()`.

## Accessibility

- Always provide `labelText` or a clear `hintText`; labels are announced by the input.
- Surface errors via `errorMessage` (not color alone) and connect them to the failing field.
- Password fields should label the visibility toggle; the default icons are icon-only.
- Ensure the focused border and hint have sufficient contrast in both themes.

## Related Components

- [Button](button.md) — submit actions for forms.
- [Dropdown](dropdown.md) — constrained option selection.
- [Alert](alert.md) — form-level status/errors.

## UI Preview

Run `example/lib/form/text_field_screen.dart`. No preview GIF is committed under
`doc/assets/textfield/` yet.
