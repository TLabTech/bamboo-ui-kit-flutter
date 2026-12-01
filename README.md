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

> Upgrading from `0.0.x`? See [CHANGELOG.md](CHANGELOG.md) — this release is a breaking change.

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
