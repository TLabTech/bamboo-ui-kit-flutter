# Component Name

## Overview

One or two concise sentences describing what the component is and its role in the design system.

## Features

- Key capability 1
- Key capability 2
- Theming/accessibility notes

## When to Use

- Use when ...
- Avoid when ... (use `TAlternative` instead)

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart'; // only if Material types are used in the snippet
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
// Minimal, copy-pasteable example. Assume `context` is in build() and
// `theme` is `TThemeProvider.of(context)` unless the example shows imports.
ComponentName(
  requiredProp: 'Value',
  onAction: () {},
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `requiredProp` | `String` | required | Purpose of the property |
| `optionalProp` | `bool` | `true` | Purpose and when to change it |

Named constructors / variants, if any:

- `ComponentName.variant(...)` — short description.

## Variants

### Variant A

```dart
ComponentName.variant(...);
```

## Behavior & States

- Disabled: ...
- Loading: ...
- Error: ...

## Accessibility

- Semantics/focus order notes.
- Minimum touch target and label expectations.

## Related Components

- [Tile](tile.md) — example link to another component doc (replace with the real related page).

## UI Preview

Add a GIF/image under `doc/assets/<component>/` or point to the matching screen in `example/lib/`
when no asset is committed.
