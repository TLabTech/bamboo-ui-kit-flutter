## 0.1.0-dev.1

> Pre-release. **Breaking change** — read the migration notes before upgrading.

### Breaking Changes

- Migrated the whole package from `package:flutter/material.dart` to `package:material_ui/material_ui.dart`.
  `material_ui` is a separate type fork, not a re-export: `ThemeData`, `ColorScheme`, `TextTheme`,
  `InputDecorationTheme`, and friends are distinct types from the ones in `flutter/material`.
- `TTheme.themeData` now returns a `material_ui` `ThemeData`. That theme cannot be used by a
  `MaterialApp` from `flutter/material` (and vice versa).
- Raised the minimum environment to Dart `^3.13.0` and Flutter `>=3.47.0`.
- Major dependency bumps:
  - `dropdown_button2` `^3.1.0` → `^4.0.0`
  - `persistent_bottom_nav_bar_v2` `^6.3.2` → `^7.0.0`
  - `syncfusion_flutter_charts` `^33.2.12` → `^36.1.30`
  - `table_calendar` `^3.1.3` → `^4.0.0-dev.1`

### Changed

- Consumers must build their `MaterialApp` with `material_ui`. Apps that still depend on other
  packages using `flutter/material` need a `MaterialThemeBridge` (see "Upgrading from 0.0.x" in the
  README for a ready-to-paste implementation).
- Enabled `uses-material-design: true` so the Material icons used by kit components are available.
- `HexColor`: removed the `final` modifier from its positional parameter, which is an analyzer error
  from Dart 3.14 onward.
- `example`: upgraded the Android toolchain to Gradle 9.5.0, AGP 9.3.1, and Kotlin 2.4.20 so it builds
  on Flutter 3.50.1.
- `example`: removed the unused `forui` dependency, which still depends on `flutter/material`.
- `example`: upgraded `flutter_secure_storage` `^9.2.4` → `^11.2.0` and `cupertino_icons`
  `^1.0.8` → `^2.0.0`.
- Applied the Dart 3.14 tall-style formatter (formatting only, no semantic changes).

### Added

- `test/form/dropdown_search_test.dart`: renders, opens, and selects from `TDropdownSearch`
  (the `DropdownButton2` consumer) under a `material_ui` `MaterialApp` without assertions.
- `example/test/material_ui_screens_test.dart`: renders the calendar, chart, and bottom navigation
  screens under the kit theme without errors.
- `.pubignore`: excludes the `graphify-out/` knowledge-graph artifacts, build output, the internal
  `MIGRATION-material_ui.md` notes, and the `tool/` CI scripts from the published package.

### Fixed

- `example`: replaced the stale counter template smoke test with a test that boots the app into the
  login screen.

### Documentation

- `README.md`: documents the Flutter `>=3.47.0` requirement, the `material_ui` setup, an
  "Upgrading from 0.0.x" checklist, and the `MaterialThemeBridge` implementation for apps that
  still mix packages built on `flutter/material`.
- Component docs that used `package:flutter/material.dart` now import `material_ui`.

## 0.0.6

### Added

- `THeader.search`: new `searchFieldBorderColor` and `searchFieldBackgroundColor` parameters so the search field can match `TTextField` styling (background + `theme.border` outline).

### Documentation

- Added search field border and background examples to `doc/components/header.md`.

## 0.0.5

### Added

- `THeader.search`: new `onCleared` callback, `searchController`, `searchInitialText`, and `searchAutofocus` parameters.
- `THeader.search`: the clear button now also emits `onChanged('')` so callers can reset their results.
- `TSwitch`: `label` and `description` are now optional; omitting both renders a compact switch-only variant (default `42×24`) instead of an empty text column.

### Documentation

- Added autofocus, initial text, external controller, and clear callback examples to `doc/components/header.md`.
- Added compact switch examples to `doc/components/switch.md`.

## 0.0.4

### Added

- `TButtonPrimary`, `TButtonSecondary`, `TButtonDestructive`, `TButtonOutline`, `TButtonGhost`, and `TButtonDisable`: new `loadingPosition` parameter (`TButtonLoadingPosition.leading` or `.trailing`) to render the loading spinner on either side of the text.
- `TButton*`: new `iconSpacing` parameter to control the gap between the icon/loading spinner and the text (default `10`).
- `TButton*`: new `spaceBetween` parameter to pin the leading icon/loading to the left edge and the trailing icon/loading to the right edge, with the text centered in between.
- New `TButtonLoadingPosition` enum.

### Documentation

- Added loading position, icon spacing, and space between usage examples to `doc/components/button.md`.
- Added "Button Icon Spacing" examples to `ButtonScreen`.

## 0.0.3

### Added

- `TBadge`: new `borderColor` parameter for custom badge borders.
- `TTile`: new `valueText`, `valueStyle`, and `valueDecoration` parameters for displaying styled value pills.
- `TTile`: new checkbox support via `showCheckbox`, `isChecked`, and `onCheckboxChanged`.
- `TCalendar`: new `selectableDayPredicate` to disable specific dates; disabled dates are dimmed and non-interactive.
- Example screens: custom accordion usage in `BadgeScreen` and updated `TileScreen`, `CalendarScreen`, and `SwitchScreen`.

### Changed

- `TDropdown`: set `isExpanded: true` for improved dropdown layout.
- `TTile`: hit-test behavior changed to `HitTestBehavior.opaque`.

### Fixed

- `TCalendar`: range and multi-select selections now respect `selectableDayPredicate`.

### Documentation

- Added `selectableDayPredicate` usage examples to `doc/components/calendar.md`.

## 0.0.2

- Miscellaneous fixes and improvements.
- Documentation updates.

## 0.0.1

* Initial public release of TLab Bamboo UI Kit.
