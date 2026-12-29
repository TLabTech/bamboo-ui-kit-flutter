# Typography

Typography is provided by `TFontRegular` and `TFontBold`. Every method takes `BuildContext` and
reads the theme's `fontFamily` (default `FontFamily.inter`) via `context.watch<TThemeManager>()`.
Use them inside a widget subtree wrapped by `BlocProvider<TThemeManager>` and `TThemeProvider`.

```dart
final theme = TThemeProvider.of(context);
Text('Title', style: TFontBold.headline(context).copyWith(color: theme.foreground));
```

## Font Families

| Family | Usage | Weight Variants |
|--------|-------|-----------------|
| **Inter** | Default/primary font for all text content (`FontFamily.inter`) | Regular (400/500), Bold (500/700) |
| **Monserrat** | Optional custom `fontFamily` on `TTheme` | Regular, Bold |

## Text Styles

Both classes expose the same style names. Sizes are identical; weights differ slightly as noted.

| Style | Size | `TFontRegular` weight | `TFontBold` weight |
| --- | --- | --- | --- |
| `titleLarge(context)` | 34 | 400 | 700 |
| `title1(context)` | 28 | 400 | 700 |
| `title2(context)` | 22 | 400 | 700 |
| `title3(context)` | 20 | 400 | 500 |
| `headline(context)` | 17 | 500 | 500 |
| `body(context)` | 17 | 400 | 500 |
| `callOut(context)` | 16 | 400 | — (`TFontBold.callout`, lowercase `o`, weight 500) |
| `subHeadline(context)` | 15 | 400 | 500 |
| `footNote(context)` | 13 | 400 | 500 |
| `caption1(context)` | 12 | 400 | 500 |
| `caption2(context)` | 11 | 400 | 500 |

> Note the naming difference: `TFontRegular.callOut` uses an uppercase `O`, while
> `TFontBold.callout` uses a lowercase `o`.

## Usage Guidelines

- **Page titles**: `TFontBold.headline(context)` or `TFontBold.title2(context)`.
- **Section headers**: `TFontBold.title2(context)` / `TFontBold.title3(context)`.
- **Primary body text**: `TFontRegular.body(context)`.
- **Labels & captions**: `TFontRegular.caption1(context)` / `caption2(context)`.
- Always apply color from the theme: `.copyWith(color: theme.foreground)`.

## Customization

```dart
final theme = TThemeProvider.of(context);

Text(
  'Custom Text',
  style: TFontBold.body(context).copyWith(
    color: theme.primary,
    decoration: TextDecoration.underline,
    letterSpacing: 0.5,
  ),
);
```
