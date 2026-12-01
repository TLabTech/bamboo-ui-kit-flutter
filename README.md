# TLab Bamboo DLS
A custom widget library created by TLab for TLab.

## Documentation

| Section | Description |
|---------|-------------|
| [Design System Overview](doc/DESIGN.md) | Philosophy, architecture, component hierarchy |
| [Foundation](doc/foundation/) | Colors, typography, spacing, shadows |
| [Guides](doc/guides/) | Theme setup, interaction patterns, best practices |
| [Components](doc/components/) | Individual component documentation |

## Features

The package provides the following components and utilities:

- [**Button**](doc/components/button.md): Various button styles and behaviors.
- [**Checkbox**](doc/components/check_box.md) & [**Checkbox group**](doc/components/check_box_group.md): Checkbox widget.
- [**Radio**](doc/components/radio.md) & [**Radio Group**](doc/components/radio_group.md): Radio Button widget.
- [**Switch**](doc/components/switch.md): Input controls for selection and toggles.
- [**Text Field**](doc/components/textfield.md) & [**Dropdown**](doc/components/dropdown.md): Form inputs and dropdown selectors.
- [**Accordion**](doc/components/accordion.md): Expandable content widget.
- [**Avatar**](doc/components/avatar.md) & [**Badge**](doc/components/badge.md): Avatar and badge components for identity and notifications.
- [**Tile**](doc/components/tile.md) & [**Header**](doc/components/header.md): Layout tiles and header components.
- [**Tab**](doc/components/tab.md) & [**Stepper**](doc/components/stepper.md): Tab navigation and stepper for multi-step flows.
- [**Alert**](doc/components/alert.md) & [**Dialog**](doc/components/dialog.md): Notification and interactive dialog components.
- [**Progress**](doc/components/progress.md) & [**Slider**](doc/components/slider.md): Progress indicators and sliders for value input.
- [**Bottom Navigation**](doc/components/bottom_navigation.md): Bottom navigation with multiple styles.
- [**Calendar**](doc/components/calendar.md): Calendar widget.
- [**Charts**](doc/components/chart.md): Bar, pie, doughnut, line charts and more for data visualization.
- [**Breadcrumbs**](doc/components/breadcrumbs.md): Breadcrumb navigation.
- [**Font**](doc/components/font.md): font widget.
- [**Title Section**](doc/components/title_section.md): Section header to present a clear title.

## Getting started

**Requirements:** Flutter `>=3.47.0` and Dart `^3.13.0`.

This package renders with `material_ui`, the official standalone Material package for Flutter 3.47+.
Import `material_ui` in your app instead of `flutter/material`, otherwise `TTheme.themeData`
(a `material_ui` `ThemeData`) cannot be used by your `MaterialApp`.

Add the package to your `pubspec.yaml`:

```dart
dependencies:
  flutter:
    sdk: flutter
  material_ui: ^1.11.1
  flutter_bamboo_ui_kit:
```

Then wire the theme with a `material_ui` `MaterialApp`:

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';

MaterialApp(
  theme: theme.themeData,
  home: const MyHomePage(),
)
```

> Upgrading from `0.0.x`? This release is a breaking change: see
> [Upgrading from 0.0.x](#upgrading-from-00x) below.

## Upgrading from 0.0.x

The kit now builds on [`material_ui`](https://pub.dev/packages/material_ui) instead of
`package:flutter/material.dart`. `material_ui` is a separate type fork, not a re-export, so
`ThemeData`, `ColorScheme` and `TextTheme` are different types.

1. Raise your constraints to Dart `^3.13.0` and Flutter `>=3.47.0`.
2. Replace every `import 'package:flutter/material.dart';` with
   `import 'package:material_ui/material_ui.dart';`.
3. Build the app with the `material_ui` `MaterialApp` shown above.
4. Upgrade the Material-based packages, because older versions still import `flutter/material`:
   `dropdown_button2 ^4.0.0`, `persistent_bottom_nav_bar_v2 ^7.0.0`,
   `syncfusion_flutter_charts ^35.2.13`, `table_calendar ^4.0.0-dev.1`.

**Mixing with packages that still use `flutter/material`.** If any dependency has not migrated
yet, wrap its subtree in a bridge. Without one, those widgets throw `No Material widget found`
in debug mode and fall back to the default theme:

```dart
import 'package:flutter/material.dart' as fm;
import 'package:material_ui/material_ui.dart' as mu;

class MaterialThemeBridge extends StatelessWidget {
  const MaterialThemeBridge({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = mu.Theme.of(context);
    final scheme = theme.colorScheme;
    return Localizations.override(
      context: context,
      delegates: const [fm.DefaultMaterialLocalizations.delegate],
      child: fm.Theme(
        data: fm.ThemeData(
          brightness: theme.brightness,
          colorScheme: fm.ColorScheme.fromSeed(
            seedColor: scheme.primary,
            brightness: theme.brightness,
          ),
          scaffoldBackgroundColor: theme.scaffoldBackgroundColor,
        ),
        child: fm.Material(type: fm.MaterialType.transparency, child: child),
      ),
    );
  }
}
```

The full migration record lives in the repository as `MIGRATION-material_ui.md`.

## Usage

Example usage of a Text Field:

```dart
TTextField(
  label: "Full Name",
  hintText: "Enter your name",
  onChanged: (value) {
    print("Name: $value");
  },
)
```
