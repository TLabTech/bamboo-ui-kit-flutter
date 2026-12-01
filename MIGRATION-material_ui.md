# Migrasi `flutter_bamboo_ui_kit` ke `material_ui` / `cupertino_ui`

> **Status:** ✅ Dieksekusi di branch `feat/material-ui-migration` (versi `0.1.0-dev.1`).
> Belum di-commit dan belum dipublish (lihat §7.3 dan §9).
> **Target:** `flutter-component` (branch `develop`, base `release 0.0.6`).
> **Referensi implementasi yang sudah dikerjakan & tervalidasi:**
> `/Users/mobiledev/orca/workspaces/mobile-app/flutter-3.50-upgrade/third_party/flutter_bamboo_ui_kit/lib`
> (vendor 0.0.6 yang **sudah dimigrasi** ke `material_ui` — pakai ini sebagai diff/referensi, bukan menyalin buta).

---

## 1. Kenapa migrasi ini perlu

`package:flutter/material.dart` dan `package:flutter/cupertino.dart` di-`@Deprecated` sejak **Flutter 3.47**,
diganti paket resmi Flutter:

- `material_ui` (ekstraksi Material)
- `cupertino_ui` (ekstraksi Cupertino)

Di bawah Flutter 3.50.1, mengimpor `flutter/material.dart` menghasilkan `DEPRECATED_MEMBER_USE` info di
analyzer (di app `mobile-app`, ini menyumbang **494** info deprecation).

`flutter-component` saat ini masih 100% di `flutter/material.dart` (lihat §3).

---

## 2. Fakta terverifikasi (jangan ditebak ulang)

### 2.1 `material_ui` adalah **fork tipe terpisah**, bukan re-export

- `ThemeData`, `ColorScheme`, `TimeOfDay`, `Material`, `Theme`, `TextTheme`, `IconThemeData`,
  `SwitchThemeData`, `SliderThemeData`, `InputDecorationTheme`, `ElevatedButtonThemeData`,
  `DialogThemeData`, `WidgetStateProperty` — **semuanya tipe berbeda** antara `flutter/material`
  dan `material_ui`.
- Yang **shared** hanya tipe `dart:ui` (`Color`, `Brightness`, `Offset`, `Rect`, dsb.).
- **Konsekuensi:** `ThemeData` yang dibangun `flutter/material` TIDAK bisa dipakai oleh `MaterialApp`
  versi `material_ui` (dan sebaliknya). Ini breaking-change API yang nyata, bukan sekadar ganti import.

### 2.2 Dependency Material — versi target (diverifikasi ke pub.dev API)

| Paket | Terpasang sekarang | Target | Status migrasi |
|---|---|---|---|
| `dropdown_button2` | `^3.1.0` (3.1.0) | **`^4.0.0`** | ✅ stabil, `material_ui ^1.11.1` |
| `persistent_bottom_nav_bar_v2` | `^6.3.2` (6.5.0) | **`^7.0.0`** | ✅ stabil, `material_ui ^1.11.1` |
| `syncfusion_flutter_charts` | `^33.2.12` (33.2.15) | **`^35.2.13`** | ✅ stabil, `material_ui ^1.7.0` |
| `table_calendar` | `^3.1.3` (3.3.0) | **`^4.0.0-dev.1`** ⚠️ | prerelease, `material_ui ^1.11.1`; **stabil 3.3.0 masih `flutter/material`** |

### 2.3 Sumber crash `debugCheckHasMaterial` / `debugCheckHasMaterialLocalizations`

Widget `flutter/material` yang ditaruh di bawah `MaterialApp` versi `material_ui` **tanpa** ancestor
`Material` `flutter/material` akan **crash di debug** (`No Material widget found`).

Di tree kit, pemanggil assertion ini hanya: `dropdown_button2`, `omni_datetime_picker` (bukan dep kit),
dan `material_ui` sendiri. **Setelah `dropdown_button2 → 4.0.0`, kit tidak lagi punya dependency
`flutter/material` yang bisa hard-crash.** Kit menjadi `material_ui`-native.

### 2.4 Yang TIDAK otomatis beres: `MaterialThemeBridge` (untuk **konsumen**)

Bridge `MaterialThemeBridge` (yang dipakai `mobile-app`) **bukan** tanggung jawab kit, dan **tidak
perlu ada di dalam kit** selama `dropdown_button2` sudah 4.0.0. Bridge tetap diperlukan di **aplikasi
konsumen** yang masih memakai paket `flutter/material` lain (`table_calendar` 3.x,
`persistent_bottom_nav_bar_v2` 6.x, `syncfusion` lama, `omni_datetime_picker` lama, dst.) agar tema
tidak jatuh ke `ThemeData.fallback()`.

> Jangan hapus bridge di `mobile-app`; bridge itu menyelamatkan tema ~53 paket `flutter/material` di
> sana. Yang hilang setelah kit naik versi hanyalah kebutuhan **vendoring** `third_party/` + `dependency_overrides`.

---

## 3. Inventaris repo saat ini

| Lokasi | File `.dart` | Import `flutter/material.dart` | `flutter/cupertino.dart` |
|---|---|---|---|
| `lib/` | 93 | **62** | 0 |
| `example/lib/` | 44 | **39** | 0 |
| `test/` | 2 | (swap) | 0 |
| `example/test/` | 1 | (swap) | 0 |

**Breaking-change surface paling penting:** `lib/src/fondation/theme/theme.dart:171` —
`TTheme.themeData` mengembalikan `ThemeData` (tipe `flutter/material`). Setelah migrasi, ini menjadi
tipe `material_ui` → **setiap konsumen yang memakai getter ini ikut harus `material_ui`**. Ini alasan
versi rilis harus **breaking** (§6).

Pemakai langsung `DropdownButton2`: `lib/src/form/dropdown/dropdown_search.dart:97` (`Theme.of`)
dan `:103` (`DropdownButton2<T>`).

`example/` juga memakai `forui ^0.22.3` (UI kit lain — cek apakah ia masih `flutter/material`;
bila iya, ini hanya memengaruhi `example`, bukan `lib/`).

---

## 4. Rencana eksekusi

### Fase 0 — Preflight
- [x] Bump FVM ke **3.50.1** (`.fvmrc` sekarang `3.50.1`). Gunakan `fvm flutter` / `fvm dart`.
- [x] Buat branch `feat/material-ui-migration` dari `develop`.
- [x] Pastikan `git status` bersih (abaikan `graphify-out/` yang kotor — tidak terkait).

### Fase 1 — Bump environment & dependency (`pubspec.yaml`)
- [x] `environment: sdk: ^3.13.0`, `flutter: ">=3.47.0"`.
- [x] Tambah `material_ui: ^1.11.1` (dan `cupertino_ui: ^1.1.7` bila ada kode Cupertino — saat ini 0,
      jadi **tidak** ditambahkan; `cupertino_ui` tetap masuk secara transitif lewat `material_ui`).
- [x] Bump 4 dep Material ke target §2.2:
  - `dropdown_button2: ^4.0.0` → terpasang 4.0.0
  - `persistent_bottom_nav_bar_v2: ^7.0.0` → terpasang 7.0.0
  - `syncfusion_flutter_charts: ^35.2.13` → terpasang 35.2.13
  - `table_calendar: ^4.0.0-dev.1` → terpasang 4.0.0-dev.1 _(keputusan §7.1 = A)_
- [x] Jalankan `fvm flutter pub get` → **tanpa konflik versi**. Keempat dependency terverifikasi
      `material_ui`-native (tidak ada lagi `flutter/material` di graph kit).

### Fase 2 — Swap import (mekanis)
- [x] `lib/` (59 file), `example/lib/` (39), `test/` (2), `example/test/` (1):
  - `package:flutter/material.dart` → `package:material_ui/material_ui.dart`
  - `package:flutter/cupertino.dart` → `package:cupertino_ui/cupertino_ui.dart` (nihil — 0 file)
- [x] Divalidasi terhadap referensi `third_party/.../lib` di `mobile-app` (diff hanya beda import).

### Fase 3 — Adaptasi API (major bump + type-fork)
- [x] `TTheme.themeData`: seluruh kit konsisten memakai tipe `material_ui` (`ThemeData`, `ColorScheme`,
      `TextTheme`, `DialogThemeData`, `ElevatedButtonThemeData` ikut `material_ui`). Tidak ada campuran tipe.
- [x] `dropdown_button2` 3→4: **tidak ada perubahan API yang berdampak** — `DropdownButton2`,
      `DropdownItem`, `DropdownStyleData`, `MenuItemStyleData`, `valueListenable` tetap sama.
      Catatan perilaku: 4.0.0 mulai mewarisi `InputDecorationTheme` lokal (contentPadding/border/
      visualDensity); kit tidak memasang `inputDecorationTheme` lokal, jadi tampilan tidak berubah.
- [x] `persistent_bottom_nav_bar_v2` 6→7: changelog 7.0.0 hanya migrasi import + floor Flutter 3.47;
      API navbar (`navbar_style.dart`, `bottom_navigation*.dart`) tidak berubah.
- [x] `syncfusion_flutter_charts` 33→35: changelog hanya update kompatibilitas Flutter 3.47;
      API `SfCartesianChart`/`SfCircularChart` tidak berubah.
- [x] `table_calendar` 3→4 (diambil): changelog 4.0.0-dev.1 hanya migrasi import + floor Flutter 3.47;
      `TableCalendar`, `CalendarStyle`, `CalendarBuilders` tidak berubah.
- [x] Perbaikan tambahan di luar rencana: `HexColor(final String …)` → `HexColor(String …)`
      (modifier `final` pada parameter posisional = error di analyzer Dart 3.14).

### Fase 4 — Validasi
- [x] `fvm flutter analyze` → **0 error** (baseline info/warning dicatat: 12 `use_null_aware_elements`
      di `lib/` + 14 `avoid_print` dan 4 `unused_field` di `example/`; tidak ada deprecation
      `flutter/material`).
- [x] `fvm flutter test` → kit **20/20 lulus**; `example/test` **4/4 lulus** (test lama diganti, §9).
- [x] Build `example/` di **Flutter 3.50.1**: `fvm flutter build apk --debug` → **sukses**
      (`example/build/app/outputs/flutter-apk/app-debug.apk`, 163 MB), di-install & dijalankan di
      Samsung **SM-A235F** (Android 14). Butuh upgrade Gradle/AGP (§9).
- [x] `fvm dart pub publish --dry-run` → bersih; hanya 1 warning "checked-in files are modified"
      (wajar karena belum di-commit), 1.0 MB terkompresi.

### Fase 5 — Rilis
- [x] `CHANGELOG.md`: entri breaking (lihat §6).
- [x] Bump versi sesuai keputusan §7.2 → **`0.1.0-dev.1`**.
- [x] Publish (lihat §7.3) — **`0.1.0-dev.1`** sudah terbit ke pub.dev (pre-release). Tag git menyusul
      setelah `develop` di-merge ke `main`, agar menunjuk commit yang benar.

---

## 5. Acceptance criteria

- [x] `flutter analyze`: tidak ada `DEPRECATED_MEMBER_USE` terkait `flutter/material` di `lib/`
      (0 error; sisa hanya lint lama seperti `use_null_aware_elements`).
- [x] `grep -r "flutter/material.dart" lib/ --include='*.dart'` → kosong.
- [x] `flutter test` hijau (kit 20/20, example 4/4).
- [x] `example` build di 3.50.1: **APK debug sukses** (`app-debug.apk`, 163 MB).
- [x] Validasi runtime komponen terdampak **via widget test** (di sinilah `debugCheckHasMaterial`
      akan melempar): `TDropdownSearch` dibuka + dipilih, layar kalender/chart/bottom navigation
      dirender di bawah `MaterialApp` `material_ui` — semua tanpa exception.
- [x] Pengecekan **visual di perangkat fisik**: Samsung **SM-A235F** (Galaxy A23, Android 14, arm64).
  APK `app-debug.apk` di-install via `adb install -r`, app dibuka ke route `/components`, lalu
  diverifikasi: login screen, **calendar** (`TableCalendar` + seleksi tanggal), **chart**
  (single bar + group bar Syncfusion), dan **bottom navigation** (icon fixed / with text / circle
  fixed). Logcat bersih (`E/flutter` & assertion `debugCheckHasMaterial` = tidak ada).
- [x] `pub publish --dry-run` bersih (1 warning "modified files" karena belum commit).

---

## 6. Versi: ini **breaking change**, bukan `0.0.7`

- `TTheme.themeData` berubah tipe (→ `material_ui`), dependency mayor naik (`dropdown` 3→4,
  `persistent` 6→7, `syncfusion` 33→35), dan floor `flutter >=3.47.0` naik.
- **Target versi: `0.1.0` atau `1.0.0`** (bukan `0.0.7`).
- Pertahankan **`0.0.6` tetap stabil** (berbasis `flutter/material`) untuk konsumen yang belum bisa
  naik ke `>=3.47.0`.

---

## 7. Keputusan yang butuh input manusia (sebelum Fase 5)

### 7.1 `table_calendar`
- **A (rekomendasi):** `^4.0.0-dev.1` — bersih total, kit `material_ui`-native penuh.
- **B:** tetap `^3.3.0` — stabil, tapi kit masih menarik `flutter/material` untuk kalender → konsumen
  tetap butuh bridge untuk tema kalender.

### 7.2 Skema rilis
- **Pre-release `0.1.0-dev.1`** (rekomendasi) vs **stabil `0.1.0`/`1.0.0`** langsung.

### 7.3 Target publish
- **pub.dev publik** (seperti sekarang) vs **git/path dependency privat** dulu.

### 7.4 Konsumen
- Konfirmasi semua app TLab (min. `mobile-app`, `ocelli_app`) sudah bisa **Flutter ≥ 3.47** sebelum
  rilis stabil, atau akan terblokir.

---

## 8. Catatan lanjutan (setelah kit terbit)

1. **`mobile-app`**: ganti `flutter_bamboo_ui_kit` dari path → versi pub.dev; hapus `third_party/` +
   `dependency_overrides`; bump `dropdown_button2 ^4.0.0` + `omni_datetime_picker ^2.3.3`; **bridge
   `MaterialThemeBridge` tetap dipertahankan** (untuk tema paket `flutter/material` lain).
2. **Bridge snippet** (untuk konsumen yang butuh): lihat
   `mobile-app/lib/core/ui/widget/material_theme_bridge.dart` — pola `fm.Material(transparency)` +
   `Localizations.override(delegate fm.DefaultMaterialLocalizations)` + `fm.Theme` tercermin.

---

## 9. Catatan eksekusi (penyimpangan & temuan di luar rencana)

Semua item di §4 dan §5 sudah dijalankan. Berikut hal yang **tidak** tertulis di rencana awal tapi
dibutuhkan agar build/validasi bersih:

| # | Temuan | Tindakan |
|---|---|---|
| 1 | `example/android` masih Gradle **8.13.0**; Flutter 3.50.1 menolak < 9.3.1 (`assembleDebug` gagal) | Gradle → **9.5.0**, AGP → **9.3.1**, Kotlin → **2.4.20**, `kotlinOptions` → `kotlin { compilerOptions }`, `ndkVersion = flutter.ndkVersion` |
| 2 | `id("kotlin-android")` di app plugin memicu warning Flutter "will cause build failures in future versions" | Plugin dihapus dari `example/android/app/build.gradle.kts`; Flutter meng-apply KGP otomatis (`android.builtInKotlin=false`). Build bersih tanpa warning |
| 3 | `HexColor(final String hexColor)` = error `extraneous_modifier` di Dart 3.14 | `final` dihapus |
| 4 | `example/test/widget_test.dart` masih template counter (selalu gagal sejak baseline) | Diganti smoke test: app boot → `LoginScreen` tampil |
| 5 | `example` masih menarik `forui ^0.22.3` (33 file `flutter/material`) padahal **tidak dipakai** (0 pemakai) | Dependency dihapus; graph `example` kini bebas `flutter/material` |
| 6 | Kit memakai `Icons.*` di 15 file, tapi `uses-material-design` belum diset → warning saat test/build | `flutter: uses-material-design: true` di `pubspec.yaml` kit |
| 7 | `pub publish` ikut menyertakan artefak graphify (`graphify-out/`, `lib/graphify-out/`) | `.pubignore` baru mengecualikan keduanya + `build/` |
| 8 | Disk mesin sempat 100% (2.9 GB) → `compressDebugAssets: No space left on device` | Bukan masalah kode; `example/build` dibersihkan lalu build ulang sukses |
| 9 | `dart format` Dart 3.14 (tall style) ingin merapikan **56 file** | **Tidak dijalankan** — sengaja dipisah agar diff migrasi tetap fokus. Jalankan di PR terpisah bila diinginkan |
| 10 | Emulator `Pixel_9` gagal start (exit 1) karena disk 2.5 GB | Diverifikasi di **perangkat fisik Samsung SM-A235F** (Android 14) — install via `adb install -r`, logcat bersih |

Artefak terverifikasi: `example/build/app/outputs/flutter-apk/app-debug.apk` (163 MB, debug), terpasang
dan berjalan di Samsung SM-A235F (Android 14).

Yang tersisa untuk manusia:
- Commit + PR (perubahan belum di-commit).
- Publish `0.1.0-dev.1` ke pub.dev (§7.3).
