# Progress

## Overview

`TProgress` displays determinate progress as a linear bar or circular ring. The value is clamped to
`0.0`–`1.0`.

## Features

- Linear (`TProgress`) and circular (`TProgress.circular`) variants.
- Value clamping to the valid `0.0`–`1.0` range.
- Circular variant shows a percentage label and supports custom size/stroke width.
- Theme-aware colors with per-instance overrides.

## When to Use

- Use for determinate tasks with known progress (uploads, onboarding steps, completion).
- Use [TStepper](stepper.md) for multi-step processes with discrete stages.
- Avoid using a progress indicator for unknown-duration loading where an indeterminate spinner is
  more appropriate.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TProgress(
  value: 0.75,
  color: theme.primary,
  backgroundColor: theme.border,
);
```

## API

### `TProgress` (linear)

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `double` | required | Progress between `0.0` and `1.0` (clamped). |
| `color` | `Color?` | `theme.primary` | Filled bar color. |
| `backgroundColor` | `Color?` | `theme.border` | Track color. |

### `TProgress.circular`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `double` | required | Progress between `0.0` and `1.0` (clamped). |
| `size` | `double` | `120` | Diameter of the ring. |
| `strokeWidth` | `double` | `6.0` | Ring thickness. |
| `color` | `Color?` | `theme.primary` | Ring progress color. |
| `backgroundColor` | `Color?` | `theme.border` | Ring track color. |
| `valueColor` | `Color?` | `theme.foreground` | Percentage label color. |

## Variants

### Circular

```dart
TProgress.circular(
  value: 0.4,
  size: 96,
  strokeWidth: 8,
);
```

## Behavior & States

- Values `< 0` clamp to `0.0`; values `> 1` clamp to `1.0`.
- The linear variant expands to available width; the circular variant uses `size × size`.
- The circular percentage label uses `size * 0.2` as its font size.
- No indeterminate animation is exposed; pass a fixed value.

## Accessibility

- Pair progress with a visible label ("Uploading… 75%") so the meaning is clear.
- The circular variant shows text, but the linear variant has no text; add a `Semantics(label: ...,
  value: ...)` when progress is important.
- Ensure track/fill contrast is sufficient in both themes.

## Related Components

- [Stepper](stepper.md) — discrete multi-step progress.
- [Alert](alert.md) — status messages shown with progress.
- [Chart](chart.md) — data visualization for richer metrics.

## UI Preview

Run `example/lib/feedback/progress_screen.dart`. No preview GIF is committed under
`doc/assets/progress/` yet.
