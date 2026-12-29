# Switch

## Overview

`TSwitch` is a boolean toggle available in two layouts: a labeled row (label/description/error) and
a compact standalone switch when both `label` and `description` are omitted.

## Features

- Labeled and compact modes from the same widget.
- Controlled `value` with `onChanged`.
- Error and disabled states.
- Optional lock-when-enabled behavior to prevent turning a setting off.
- Custom inactive colors and dimensions.
- Theme-aware active colors.

## When to Use

- Use for immediate on/off settings (notifications, dark mode, availability).
- Use [Checkbox](check_box.md) when the choice is part of a form submitted later.
- Use [Radio Group](radio_group.md) when there are more than two exclusive options.
- Use `lockWhenEnabled: true` when an enabled feature must not be turned off from this control
  (for example, a required security setting).

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TSwitch(
  label: 'Email notifications',
  description: 'Receive updates about your account.',
  value: notificationsEnabled,
  onChanged: (value) {
    setState(() => notificationsEnabled = value);
  },
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `bool` | required | Current on/off state. |
| `onChanged` | `ValueChanged<bool>` | required | Called with the new value when toggled. |
| `label` | `String?` | `null` | Primary label; omit together with `description` for compact mode. |
| `description` | `String?` | `null` | Supporting text. |
| `error` | `String?` | `null` | Error text shown below the label. |
| `isEnabled` | `bool` | `true` | Disables interaction when `false`. |
| `isError` | `bool` | `false` | Applies destructive/error colors. |
| `lockWhenEnabled` | `bool` | `false` | Ignores attempts to change from `true` to `false`. |
| `inactiveTrackColor` | `Color?` | `theme.background` | Track color when off (labeled mode). |
| `inactiveThumbColor` | `Color?` | `theme.border` | Thumb color when off (labeled mode). |
| `width` | `double?` | `42` (compact) | Custom width. |
| `height` | `double?` | `24` (compact) | Custom height. |

## Variants

### Compact switch (no label)

```dart
TSwitch(
  value: isActive,
  onChanged: (value) {
    setState(() => isActive = value);
  },
);
```

### Error state

```dart
TSwitch(
  label: 'Public profile',
  description: 'Visible to everyone',
  value: isPublic,
  error: 'This setting is locked by your organization.',
  isError: true,
  onChanged: (value) {},
);
```

### Locked on

```dart
TSwitch(
  label: 'Two-factor authentication',
  value: true,
  lockWhenEnabled: true,
  onChanged: (value) {},
);
```

## Behavior & States

- Controlled: the visual state changes only when the parent updates `value`.
- `isEnabled: false` disables the switch and reduces opacity.
- When `label == null && description == null`, the compact switch renders without text and exposes
  `Semantics(toggled: ..., enabled: ...)`.
- With `lockWhenEnabled: true`, a toggle from `true` to `false` is ignored (the callback is not
  invoked); turning on from `false` is allowed.
- Labeled mode uses `FittedBox`, so custom `width`/`height` scale the switch inside its slot.

## Accessibility

- Always provide a `label` in forms unless the switch is paired with an adjacent external label.
- Compact switches expose toggled/enabled semantics, but have no spoken label; wrap with
  `Semantics(label: '...')` in that case.
- Do not rely on color alone for errors; include `error` text.

## Related Components

- [Checkbox](check_box.md) — form-style boolean choice.
- [Radio Group](radio_group.md) — exclusive choices beyond two options.
- [Slider](slider.md) — continuous setting values.

## UI Preview

Run `example/lib/form/switch_screen.dart`. No preview GIF is committed under
`doc/assets/checkbox/` yet.
