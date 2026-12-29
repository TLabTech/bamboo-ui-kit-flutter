# Button

## Overview

Buttons trigger actions. Bamboo provides semantic variants (`TButtonPrimary`, `TButtonSecondary`,
`TButtonDestructive`, `TButtonOutline`, `TButtonGhost`, and `TButtonDisable`), each with a
full-width text constructor and a square `.icon` constructor.

## Features

- Six semantic styles: primary, secondary, destructive, outline, ghost, disable.
- Text buttons and `.icon` buttons.
- Loading state with configurable position (`TButtonLoadingPosition.leading` / `trailing`).
- Optional `prefixIcon` / `suffixIcon` for text buttons.
- Long-press support via `onLongPress` and `longPressDuration`.
- Theme-aware colors by default, with color overrides per variant.
- Minimum 48dp touch height (`minimumSize` defaults to `Size(double.infinity, 48)`).

## When to Use

- **Primary**: one main action per screen or form (save, continue, confirm).
- **Secondary**: supporting actions (back, skip, secondary choice).
- **Destructive**: deleting, revoking, or discarding data.
- **Outline**: low-emphasis actions that still need a visible boundary.
- **Ghost**: tertiary actions and toolbar-style actions without a fill.
- **Disable**: a button that should appear disabled; prefer `onPressed: null` on other variants
  when the action can become enabled again.
- **`.icon`**: icon-only toolbars and compact actions; always provide a semantic label/tooltip.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TButtonPrimary(
  text: 'Save changes',
  onPressed: () {
    // Handle action
  },
);
```

## API

Shared by all six button classes unless noted:

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `String?` | required | Button label (text constructor). |
| `onPressed` | `VoidCallback?` | required | Tap callback; required by the constructor. |
| `onLongPress` | `VoidCallback?` | `null` | Long-press callback. |
| `longPressDuration` | `Duration?` | `1s` (Ghost/Outline/Secondary/Disable), `null` (Primary/Destructive) | Hold time before `onLongPress`. |
| `loading` | `bool` | `false` | Shows a spinner and disables taps. |
| `loadingPosition` | `TButtonLoadingPosition` | `leading` | Spinner before or after the content. |
| `loadingColor` | `Color?` | variant color | Spinner color. |
| `textStyle` | `TextStyle?` | variant default | Label style. |
| `prefixIcon` / `suffixIcon` | `Widget?` | `null` | Icons beside the label (text constructors). |
| `iconSpacing` | `double` | `10` | Space between content and icon/spinner. |
| `spaceBetween` | `bool` | `false` | Spread content across the button width. |
| `child` | `Widget?` | `null` | Custom content replacing the default label/spinner layout. |
| `centerContent` | `bool` | `true` | Center content horizontally. |
| `padding` | `EdgeInsetsGeometry?` | `EdgeInsets.only(top: 10, bottom: 10, left: 12, right: 12)` | Internal padding. |
| `minimumSize` | `Size` | `Size(double.infinity, 48)` (`48×48` for `.icon`) | Minimum button size. |
| `maximumSize` | `Size` | same as minimum | Maximum button size. |
| `minFontSize` | `double` | `12.0` | Minimum label size when text scales. |
| `borderRadius` | `double` | `8` | Corner radius (not available on `TButtonGhost`). |

Variant-specific parameters:

| Variant | Extra parameters |
| --- | --- |
| `TButtonPrimary` / `TButtonDestructive` / `TButtonSecondary` | `backgroundColor`, `onPressedBackgroundColor`, `loadingColor`, `borderRadius`. |
| `TButtonOutline` | `backgroundColor` (default transparent), `borderColor`, `loadingColor`, `borderRadius`. |
| `TButtonGhost` | `normalColor`, `pressedColor`, `loadingColor`. |
| `TButtonDisable` | Same parameters as primary; rendered in the disabled style. |

Named constructors:

- `.icon({required Widget icon, required VoidCallback? onPressed, ...})` — square 48×48 icon
  button; supports `onLongPress`, `loading`, `loadingPosition`, `iconSpacing`, etc.

## Variants

```dart
TButtonPrimary(text: 'Continue', onPressed: () {});
TButtonSecondary(text: 'Back', onPressed: () {});
TButtonDestructive(text: 'Delete', onPressed: () {});
TButtonOutline(text: 'Learn more', onPressed: () {});
TButtonGhost(text: 'Skip', onPressed: () {});
TButtonDisable(text: 'Unavailable', onPressed: () {});
```

### Loading

```dart
TButtonPrimary(
  text: 'Submitting',
  loading: true,
  loadingPosition: TButtonLoadingPosition.trailing,
  onPressed: () {},
);
```

### With icons

```dart
TButtonPrimary(
  text: 'Add item',
  prefixIcon: const Icon(Icons.add, size: 18),
  onPressed: () {},
);

TButtonOutline.icon(
  icon: const Icon(Icons.share),
  onPressed: () {},
);
```

### Long press

```dart
TButtonPrimary(
  text: 'Hold to confirm',
  longPressDuration: const Duration(seconds: 2),
  onLongPress: () {
    // Confirmed
  },
  onPressed: () {},
);
```

## Behavior & States

- **Normal / pressed**: colors animate from the variant's default or pressed token.
- **Loading**: `loading: true` shows the spinner and ignores presses; keep `onPressed` non-null to
  preserve the variant's sizing, or use the disabled state intentionally.
- **Disabled**: `TButtonDisable` provides the disabled look; for dynamic enablement, guard the
  action in `onPressed` or switch to `TButtonDisable` when disabled.
- **Long press**: fires `onLongPress` after `longPressDuration`; `onPressed` still fires on a quick
  tap.
- **`.icon` buttons**: fixed 48×48 by default; adjust `minimumSize`/`maximumSize` if needed.

## Accessibility

- Text buttons announce their label; `onPressed` makes them focusable and activatable.
- Icon-only `.icon` buttons have no text label: wrap with `Semantics(label: '...')` and/or a
  `Tooltip` so screen readers announce the action.
- Keep the default 48dp minimum touch target unless a larger target is wrapped around it.
- While `loading` is true, ensure the screen communicates progress via text or an alert.

## Related Components

- [TextField](textfield.md) — form submit buttons pair with text inputs.
- [Dialog](dialog.md) — confirmation dialogs use button actions.
- [Header](header.md) — header actions use `THeaderAction` rather than buttons.

## UI Preview

Run `example/lib/form/button_screen.dart`. No preview GIFs are committed under
`doc/assets/button/` yet.
