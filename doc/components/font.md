# Font (Typography)

## Overview

`TFontRegular` and `TFontBold` provide the Bamboo text styles. They are not widgets; each method
takes `BuildContext` and returns a `TextStyle` using the active theme's `fontFamily` (default
`FontFamily.inter`).

## Features

- Consistent type scale from `caption2` (11) to `titleLarge` (34).
- Regular and bold weight helpers with the same style names.
- Theme-aware font family via `TThemeManager`.
- Works with `.copyWith(color: theme.*)` for semantic colors.

## When to Use

- Use `TFontRegular.*`/`TFontBold.*` for every text style instead of manual `TextStyle` sizes.
- Avoid hardcoding `TextStyle(fontSize: ...)` or font families.
- Pair with `theme.foreground`/`theme.mutedForeground` etc. for color.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      'Page title',
      style: TFontBold.headline(context).copyWith(color: theme.foreground),
    ),
    const SizedBox(height: 8),
    Text(
      'Supporting body copy.',
      style: TFontRegular.body(context).copyWith(color: theme.mutedForeground),
    ),
  ],
);
```

## API

Both classes expose static methods taking `BuildContext`:

| Method | Size | `TFontRegular` weight | `TFontBold` weight |
| --- | --- | --- | --- |
| `titleLarge(context)` | 34 | 400 | 700 |
| `title1(context)` | 28 | 400 | 700 |
| `title2(context)` | 22 | 400 | 700 |
| `title3(context)` | 20 | 400 | 500 |
| `headline(context)` | 17 | 500 | 500 |
| `body(context)` | 17 | 400 | 500 |
| `callOut(context)` / `callout(context)` | 16 | 400 | 500 |
| `subHeadline(context)` | 15 | 400 | 500 |
| `footNote(context)` | 13 | 400 | 500 |
| `caption1(context)` | 12 | 400 | 500 |
| `caption2(context)` | 11 | 400 | 500 |

> Naming note: `TFontRegular.callOut` uses an uppercase `O`; `TFontBold.callout` uses a lowercase
> `o`.

## Variants

### Hierarchy example

```dart
Text('Screen title', style: TFontBold.title2(context));
Text('Section header', style: TFontBold.title3(context));
Text('Body copy', style: TFontRegular.body(context));
Text('Required field', style: TFontRegular.caption2(context));
```

### Customization

```dart
Text(
  'Underlined link',
  style: TFontRegular.body(context).copyWith(
    color: theme.primary,
    decoration: TextDecoration.underline,
  ),
);
```

## Behavior & States

- Reads `context.watch<TThemeManager>()`, so text rebuilds when the theme (and therefore
  `fontFamily`) changes.
- Must be called with a `BuildContext` below `BlocProvider<TThemeManager>`.
- Does not apply color; always chain `.copyWith(color: ...)`.

## Accessibility

- Respect the default text scale; avoid overriding `fontSize` unless necessary.
- Keep body text at least 12–13sp for readability; use `footNote`/`caption1` for supporting copy.
- Ensure color contrast against the background (WCAG AA: 4.5:1 for normal text).

## Related Components

- [Typography guide](../foundation/typography.md) — type scale and guidelines.
- [Colors](../foundation/colors.md) — semantic color tokens.
- [Theme Setup](../guides/theme-setup.md) — required `TThemeManager` wiring.

## UI Preview

Typography is rendered across every example screen; see
[`doc/foundation/typography.md`](../foundation/typography.md) and the example app.
