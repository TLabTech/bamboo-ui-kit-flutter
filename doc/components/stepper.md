# Stepper

## Overview

`TStepper` is a compact progress indicator for multi-step flows, showing the current step relative
to the total number of steps.

## Features

- Step count and current step index.
- Custom active and inactive colors.
- Theme-aware defaults.
- Stateless and easy to place in headers/forms.

## When to Use

- Use in multi-screen onboarding, checkout, or wizard flows.
- Use [Progress](progress.md) for continuous percentage progress.
- Avoid using stepper indicators for very large step counts; they are meant for short flows.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TStepper(
  currentStep: 1,
  totalSteps: 4,
  activeColor: theme.primary,
  inactiveColor: theme.border,
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `currentStep` | `int` | required | Zero-based current step index. |
| `totalSteps` | `int` | required | Total number of steps. |
| `activeColor` | `Color?` | `theme.primary` | Color for completed/current steps. |
| `inactiveColor` | `Color?` | `theme.border` | Color for upcoming steps. |

## Variants

### Step 2 of 3

```dart
TStepper(currentStep: 1, totalSteps: 3);
```

## Behavior & States

- Purely presentational; the parent advances `currentStep`.
- `currentStep` is zero-based (`0` is the first step).
- Keep `currentStep < totalSteps`; guard the parent state to prevent out-of-range values.

## Accessibility

- Show accompanying text ("Step 2 of 4") or a page title so the indicator is understandable.
- Do not rely on color alone to show the current step unless the visual shape also changes.
- Ensure sufficient contrast for active/inactive segments.

## Related Components

- [Progress](progress.md) — continuous progress bar/ring.
- [Bottom Navigation](bottom_navigation.md) — top-level destinations instead of steps.
- [Button](button.md) — next/back actions for the flow.

## UI Preview

Run `example/lib/navigation/stepper_screen.dart`. No preview GIF is committed under
`doc/assets/stepper/` yet.
