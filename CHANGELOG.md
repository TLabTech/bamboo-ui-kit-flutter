## 0.1.0-dev.1

> Pre-release. **Breaking change** — baca catatan migrasi sebelum upgrade.

### Breaking Changes

- Migrasi seluruh paket dari `package:flutter/material.dart` ke `package:material_ui/material_ui.dart`.
  `material_ui` adalah **fork tipe terpisah**, bukan re-export: `ThemeData`, `ColorScheme`, `TextTheme`,
  `InputDecorationTheme`, dan lainnya adalah tipe berbeda dari `flutter/material`.
- `TTheme.themeData` sekarang mengembalikan `ThemeData` milik `material_ui`. Tema ini **tidak** bisa
  dipakai oleh `MaterialApp` dari `flutter/material` (dan sebaliknya).
- Minimum environment naik: Dart `^3.13.0`, Flutter `>=3.47.0`.
- Dependency mayor:
  - `dropdown_button2` `^3.1.0` → `^4.0.0`
  - `persistent_bottom_nav_bar_v2` `^6.3.2` → `^7.0.0`
  - `syncfusion_flutter_charts` `^33.2.12` → `^35.2.13`
  - `table_calendar` `^3.1.3` → `^4.0.0-dev.1`

### Changed

- Konsumen wajib memakai `MaterialApp` dari `material_ui`. Aplikasi yang masih memakai paket
  `flutter/material` lain perlu `MaterialThemeBridge` (lihat catatan migrasi).
- `uses-material-design: true` diaktifkan agar ikon Material yang dipakai komponen kit tersedia.
- `HexColor`: menghapus modifier `final` pada parameter posisional (error di analyzer Dart 3.14).

### Fixed

- `example`: mengganti smoke test template counter yang sudah tidak relevan dengan test boot
  aplikasi menuju layar login.

### Added

- Regression test `test/form/dropdown_search_test.dart`: `TDropdownSearch` (pemakai `DropdownButton2`)
  dirender, dibuka, dan memilih nilai di bawah `MaterialApp` `material_ui` tanpa assertion.
- Regression test `example/test/material_ui_screens_test.dart`: layar kalender, chart, dan bottom
  navigation dirender di bawah tema kit tanpa error.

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
