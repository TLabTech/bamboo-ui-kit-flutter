# Theme Setup

> **Important (Bamboo `0.1.0-dev.1`+):** Bamboo uses [`material_ui`](https://pub.dev/packages/material_ui),
> not `package:flutter/material.dart`. `material_ui` is a separate type fork, so `ThemeData`,
> `ColorScheme`, `TextTheme` and friends are different types from the ones in `flutter/material`.
> Always build the app `MaterialApp` with `package:material_ui/material_ui.dart`.
> If another dependency still imports `flutter/material`, wrap that subtree in a
> `MaterialThemeBridge` (see "Upgrading from 0.0.x" in the repository `README.md`).

**Requirements:** Dart `^3.13.0`, Flutter `>=3.47.0`.

## Architecture

```
TThemeManager (Cubit<TTheme>)
    ↓
TTheme (immutable theme tokens)
    ↓
TThemeProvider (wraps Theme(data: theme.themeData))
    ↓
Child widgets (TThemeProvider.of(context) or context.watch<TThemeManager>().state)
```

| Class | Role |
| --- | --- |
| `TThemeManager` | `Cubit<TTheme>` holding the active theme; `toggleTheme(isDark)` and `setTheme(newTheme)`. |
| `TTheme` | Semantic color tokens (`primary`, `background`, `foreground`, `border`, ...) and `fontFamily`. Predefined singletons: `TTheme.lightTheme`, `TTheme.darkTheme` via `TTheme.light()` / `TTheme.dark()`. |
| `TThemeProvider` | Provides the theme below `BlocProvider<TThemeManager>`; `TThemeProvider.of(context)` watches the current theme. |

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
```

`core.dart` re-exports the components, `TTheme`, `TThemeManager`, `TThemeProvider`, `TFontRegular`,
`TFontBold`, `TShadow`, `HexColor`, and the container helper. `flutter_bloc` is a separate dependency
of your app (already used by the kit). `TThemeProvider` requires `BlocProvider<TThemeManager>` above it.

## Setup at App Level

```dart
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    BlocProvider(
      create: (_) => TThemeManager(),
      child: const TThemeProvider(
        child: MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TThemeManager, TTheme>(
      builder: (context, theme) {
        return MaterialApp(
          title: 'Bamboo Design System',
          debugShowCheckedModeBanner: false,
          theme: theme.themeData,
          home: const MyHomePage(),
        );
      },
    );
  }
}
```

Pass custom themes to `TThemeManager(lightTheme: ..., darkTheme: ...)` when needed (see
[Custom Theme](#custom-theme)).

## Theme Switching

Put the toggle in a widget that watches the theme so it rebuilds when the theme changes:

```dart
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = TThemeProvider.of(context);
    final isDarkMode = theme == TTheme.darkTheme;

    return IconButton(
      onPressed: () {
        context.read<TThemeManager>().toggleTheme(!isDarkMode);
      },
      icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
    );
  }
}
```

To set a specific theme manually, use `context.read<TThemeManager>().setTheme(myTheme)`.

## Accessing Theme Colors

```dart
final theme = TThemeProvider.of(context);
// Equivalent to: final theme = context.watch<TThemeManager>().state;

Container(
  color: theme.background,
  child: Text(
    'Content',
    style: TFontRegular.body(context).copyWith(color: theme.foreground),
  ),
);
```

Never hardcode hex values inside widgets; use `theme.*` tokens. Raw palette values are available
through `HexColor(primary500)` and friends when a design token does not exist yet (see
[Colors](../foundation/colors.md)).

## Custom Theme

`TTheme` has no `copyWith`; all 31 color tokens plus `fontFamily` are required by its constructor.
Start from the built-in palette values and override only the tokens you need, then pass the pair to
`TThemeManager`:

```dart
final light = TTheme.lightTheme;
final dark = TTheme.darkTheme;

final TTheme customLight = TTheme(
  primary: HexColor(primary500),
  primaryForeground: light.primaryForeground,
  primaryPressed: light.primaryPressed,
  secondary: light.secondary,
  secondaryForeground: light.secondaryForeground,
  secondaryPressed: light.secondaryPressed,
  accent: light.accent,
  accentForeground: light.accentForeground,
  destructive: light.destructive,
  destructiveForeground: light.destructiveForeground,
  destructivePressed: light.destructivePressed,
  warning: light.warning,
  warningForeground: light.warningForeground,
  warningPressed: light.warningPressed,
  success: light.success,
  successForeground: light.successForeground,
  successPressed: light.successPressed,
  info: light.info,
  infoForeground: light.infoForeground,
  ring: light.ring,
  active: light.active,
  background: light.background,
  foreground: light.foreground,
  muted: light.muted,
  mutedForeground: light.mutedForeground,
  card: light.card,
  cardForeground: light.cardForeground,
  popover: light.popover,
  popoverForeground: light.popoverForeground,
  border: light.border,
  input: light.input,
  fontFamily: light.fontFamily,
);

final TTheme customDark = TTheme(
  // Same pattern as customLight: use dark.* as the base and override tokens.
  primary: dark.primary,
  primaryForeground: dark.primaryForeground,
  primaryPressed: dark.primaryPressed,
  secondary: dark.secondary,
  secondaryForeground: dark.secondaryForeground,
  secondaryPressed: dark.secondaryPressed,
  accent: dark.accent,
  accentForeground: dark.accentForeground,
  destructive: dark.destructive,
  destructiveForeground: dark.destructiveForeground,
  destructivePressed: dark.destructivePressed,
  warning: dark.warning,
  warningForeground: dark.warningForeground,
  warningPressed: dark.warningPressed,
  success: dark.success,
  successForeground: dark.successForeground,
  successPressed: dark.successPressed,
  info: dark.info,
  infoForeground: dark.infoForeground,
  ring: dark.ring,
  active: dark.active,
  background: dark.background,
  foreground: dark.foreground,
  muted: dark.muted,
  mutedForeground: dark.mutedForeground,
  card: dark.card,
  cardForeground: dark.cardForeground,
  popover: dark.popover,
  popoverForeground: dark.popoverForeground,
  border: dark.border,
  input: dark.input,
  fontFamily: dark.fontFamily,
);

BlocProvider(
  create: (_) => TThemeManager(
    lightTheme: customLight,
    darkTheme: customDark,
  ),
  child: const TThemeProvider(child: MyApp()),
);
```

> `TTheme.themeData` derives `Brightness` by comparing against `TTheme.darkTheme`; if you build a
> custom dark theme, `theme.themeData` may report light brightness unless you account for it in your
> own theme pipeline. Prefer `TTheme.lightTheme` / `TTheme.darkTheme` unless you need custom tokens.

## Related

- [Colors](../foundation/colors.md)
- [Typography](../foundation/typography.md)
- [Spacing](../foundation/spacing.md)
- [Shadows](../foundation/shadows.md)
- [Best Practices](best-practices.md)
