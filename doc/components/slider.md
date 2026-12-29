# Slider

## Overview

`TSlider` is a themed slider for selecting a numeric value, typically in the `0.0`–`1.0` range. It
uses a custom thumb and theme-aware active/inactive colors.

## Features

- Custom thumb with inner/outer color control.
- Theme-aware active and inactive track colors.
- Simple controlled API with a single `onChanged` callback.
- Uses `TTheme` tokens by default.

## When to Use

- Use for continuous values such as volume, brightness, or percentage.
- Use [Progress](progress.md) when the value is read-only.
- Use [Stepper](stepper.md) for discrete steps; `TSlider` has no divisions parameter.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TSlider(
  value: volume,
  onChanged: (value) {
    setState(() => volume = value);
  },
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `double` | required | Current slider value (clamped by the underlying slider). |
| `onChanged` | `ValueChanged<double>` | required | Called continuously as the thumb moves. |
| `activeColor` | `Color?` | `theme.primary` | Filled track color. |
| `inactiveColor` | `Color?` | `theme.border` | Remaining track color. |
| `thumbInnerColor` | `Color?` | theme default | Thumb center color. |
| `thumbOuterColor` | `Color?` | theme default | Thumb border/outer color. |

## Variants

### Custom colors

```dart
TSlider(
  value: progress,
  activeColor: theme.secondary,
  inactiveColor: theme.muted,
  thumbInnerColor: theme.secondaryForeground,
  thumbOuterColor: theme.secondary,
  onChanged: (value) {},
);
```

## Behavior & States

- Controlled: the thumb only moves when the parent updates `value`.
- `onChanged` is called continuously during drag.
- The widget has no `min`/`max`/`divisions` parameters; it relies on the default slider range
  (`0.0`–`1.0`). If you need another range, scale the value in the parent.
- No disabled state is exposed; pass a no-op callback or wrap/disable at the parent level.

## Accessibility

- Pair with a visible label and current value text ("Volume 60%").
- Ensure the slider has enough horizontal space for touch dragging.
- Check thumb/track contrast in both light and dark themes.

## Related Components

- [Progress](progress.md) — read-only value display.
- [Stepper](stepper.md) — discrete step progress.
- [Switch](switch.md) — binary setting.

## UI Preview

Run `example/lib/form/slider_screen.dart`. No preview GIF is committed under
`doc/assets/slider/` yet.
