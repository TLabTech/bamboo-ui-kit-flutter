# Bamboo Design System

A comprehensive design system and component library for Flutter applications, built on foundational design principles with a focus on consistency, accessibility, and developer experience.

**Version:** 0.1.0-dev.1 | **Status:** Pre-release | **Last Updated:** December 2026

> **Platform requirement:** Bamboo `0.1.0-dev.1`+ is built on
> [`material_ui`](https://pub.dev/packages/material_ui), not `package:flutter/material.dart`.
> Build the app `MaterialApp` with `material_ui` and wrap any legacy `flutter/material` dependency
> in a `MaterialThemeBridge` (see the repository `README.md`, "Upgrading from 0.0.x").
> Minimum environment: Dart `^3.13.0`, Flutter `>=3.47.0`.

---

## Start Here

| Audience | Entry point |
| --- | --- |
| Humans using components in an app | [Documentation index](README.md) → [Theme setup](guides/theme-setup.md) → [Best practices](guides/best-practices.md) |
| AI agents / coding assistants | [Documentation index](README.md) → [`llms.txt`](llms.txt) → component API tables |
| Contributors extending the kit | [Component template](components/component_template.md) + the checklist in [Documentation index](README.md) |

---

## Design Philosophy

### Core Principles

1. **Consistency First**: All components follow unified visual and behavioral patterns across the entire design system.
2. **Centralized Control**: Theme colors, typography, and spacing are managed through a single source of truth (`TTheme`).
3. **Accessibility & Clarity**: Components are designed with clear visual hierarchy and meaningful interactions.
4. **Developer Friendly**: Intuitive API and composition patterns reduce learning curve and implementation time.
5. **Dark & Light Mode Support**: Built-in theme switching enables seamless dark mode implementation.
6. **Scalability**: Token-based system allows easy customization and brand adaptation.

---

## Design System Architecture

### Layer Structure

```
┌─────────────────────────────────────┐
│   Screens & Compositions            │  (App-level UI)
├─────────────────────────────────────┤
│   Components                        │  (TButton, TTextField, THeader, etc.)
├─────────────────────────────────────┤
│   Themed Components                 │  (TButtonPrimary, TButtonSecondary, etc.)
├─────────────────────────────────────┤
│   Foundation Layer                  │  (TTheme, TFont, Colors, Spacing)
├─────────────────────────────────────┤
│   Core Tokens                       │  (HexColor, TShadow, FontFamily)
└─────────────────────────────────────┘
```

### Core Classes

| Class | Purpose | Location |
|-------|---------|----------|
| `TTheme` | Centralized theme data with semantic colors, typography, and styling tokens | `lib/src/fondation/theme/theme.dart` |
| `TThemeManager` | `Cubit<TTheme>` state management for theme switching | `lib/src/fondation/theme/theme_manager.dart` |
| `TThemeProvider` | Widget wrapper providing theme context to children | `lib/src/fondation/theme/theme_provider.dart` |
| `TFontRegular` / `TFontBold` | Typography helpers with predefined text styles | `lib/src/fondation/tfont.dart` |
| `HexColor` | Color palette with 50–950 variants per color family | `lib/src/fondation/hex_color.dart` |
| `TShadow` | Elevation system with 3 predefined shadow sizes | `lib/src/fondation/utils/tshadow.dart` |
| `TContainerWBoxDecoration` | Reusable decorated container helper | `lib/src/fondation/container/container.dart` |

---

## Component Hierarchy

### Tier 1: Foundational Components
Avatar, Badge, Icon-like building blocks.

### Tier 2: Form Components
Button (6 variants), TextField (4 variants), Checkbox (single + group), Radio (single + group),
Switch, Dropdown (simple + searchable), Slider.

### Tier 3: Navigation Components
Header/AppBar (default, nested, homepage, search, brand), Bottom Navigation, Breadcrumbs, Tabs,
Stepper, Title Section.

### Tier 4: Data Presentation & Feedback
Progress, Alert, Dialog, Accordion, Tile, Tile Group, Charts, Calendar.

### Tier 5: Composite Components
Header homepage variant, Bottom Navigation with persistent tabs, Calendar, Tile Group.

---

## Getting Started

| Section | Description |
|---------|-------------|
| [Documentation index](README.md) | Full navigation, component chooser, and AI/contributor rules |
| [Theme Setup](guides/theme-setup.md) | Initialize `TThemeManager`, connect to `material_ui` `MaterialApp`, toggle dark/light, custom themes |
| [Best Practices](guides/best-practices.md) | Coding conventions, snippet conventions, common patterns, accessibility |
| [Interaction Patterns](guides/interaction-patterns.md) | Button, form, selection, navigation, modal, loading patterns |

---

## Foundation

| Doc | Description |
|-----|-------------|
| [Colors](foundation/colors.md) | Semantic tokens, light/dark values, HexColor families 50–950 |
| [Typography](foundation/typography.md) | `TFontRegular` / `TFontBold` styles and sizes |
| [Spacing](foundation/spacing.md) | 8px base unit, spacing scale (4/8/16/24/32/48), border radius |
| [Shadows](foundation/shadows.md) | `TShadow` elevation levels (S/M/L) and usage |

---

## Components

| Component | Doc | Constructors / Variants |
|-----------|-----|--------------------------|
| Accordion | [accordion.md](components/accordion.md) | `TAccordion` |
| Alert | [alert.md](components/alert.md) | `TAlert`, `.primary`, `.destructive`, `.info` |
| Avatar | [avatar.md](components/avatar.md) | `TAvatar` (icon, text, image, notification, online; circle/roundedSquare; small/medium/large) |
| Badge | [badge.md](components/badge.md) | `TBadge`, `.primary`, `.secondary`, `.outline`, `.destructive`, `.general`, optional `leading` |
| Bottom Navigation | [bottom_navigation.md](components/bottom_navigation.md) | `TBottomNavigation`, `TBottomNavigationItem`, `TNavbarStyle`, `TBottomNavigationHelper` |
| Breadcrumbs | [breadcrumbs.md](components/breadcrumbs.md) | `TBreadcrumbs`, `TBreadcrumbItem` (left/right direction, max visible items) |
| Button | [button.md](components/button.md) | `TButtonPrimary`, `.Secondary`, `.Destructive`, `.Outline`, `.Ghost`, `.Disable`; `.icon`; loading/position/icon spacing |
| Calendar | [calendar.md](components/calendar.md) | `TCalendar` (single/multi/range), `EventData`, predicates |
| Charts | [chart.md](components/chart.md) | `TLineChart`, `TLineAreaChart`, `TBarChart`, `TGroupBarChart`, `TPieChart`, `TDoughnutChart` |
| Checkbox | [check_box.md](components/check_box.md), [check_box_group.md](components/check_box_group.md) | `TCheckBox`, `TCheckBoxGroup` |
| Dialog | [dialog.md](components/dialog.md) | `TDialog` (horizontal/vertical actions) |
| Dropdown | [dropdown.md](components/dropdown.md) | `TDropdown<T>`, `TDropdownSearch<T>` |
| Font | [font.md](components/font.md) | `TFontRegular`, `TFontBold` |
| Header | [header.md](components/header.md) | `THeader`, `.nested`, `.homepage`, `.search`, `.brand`; `THeaderAction` |
| Progress | [progress.md](components/progress.md) | `TProgress` (linear), `.circular` |
| Radio | [radio.md](components/radio.md), [radio_group.md](components/radio_group.md) | `TRadioButton<T>`, `TRadioGroup<T>` |
| Slider | [slider.md](components/slider.md) | `TSlider` |
| Stepper | [stepper.md](components/stepper.md) | `TStepper` |
| Switch | [switch.md](components/switch.md) | `TSwitch` (labeled and compact) |
| Tab | [tab.md](components/tab.md) | `TTabs` with `TabController` |
| TextField | [textfield.md](components/textfield.md) | `TTextField`, `.password`, `.multiline`, `.email` |
| Tile | [tile.md](components/tile.md), [tile_group.md](components/tile_group.md) | `TTile<T>`, `TGroupTile<T>` |
| Title Section | [title_section.md](components/title_section.md) | `TTitleSection` |

---

## Resources

- **Documentation index**: [README.md](README.md)
- **AI quick reference**: [llms.txt](llms.txt)
- **Example App**: [../example/](../example/)
- **Changelog**: [../CHANGELOG.md](../CHANGELOG.md)
- **Contributing**: [../CONTRIBUTING.md](../CONTRIBUTING.md)

---

**Maintained By**: TLab Team
