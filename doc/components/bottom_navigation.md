# Bottom Navigation

## Overview

`TBottomNavigation` wraps `persistent_bottom_nav_bar_v2` to provide a tabbed bottom navigation bar
that preserves each tab's navigation stack. Use `TNavbarStyle` for built-in visual styles and
`TBottomNavigationHelper` for programmatic tab navigation.

## Features

- Persistent per-tab navigation stacks.
- Built-in styles via `TNavbarStyle`: `style3`, `fixed3`, `fixed4`, `fixed5`, `floating3`,
  `floating4`, `floating5`.
- Tab definitions via `TBottomNavigationItem`.
- Theme-aware default background (`theme.popover`).
- Static helper for jumping to tabs and pushing screens with or without the nav bar.

## When to Use

- Use for top-level app destinations (Home, Search, Profile, etc.).
- Avoid using for flows with a clear back path; use navigation push with a [Header](header.md) back
  button instead.
- Avoid more than 5 destinations; group secondary destinations elsewhere.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
Scaffold(
  body: TBottomNavigation(
    tabs: [
      TBottomNavigationItem(
        screen: const Center(child: Text('Home')),
        activeIcon: const Icon(Icons.home),
        title: 'Home',
      ),
      TBottomNavigationItem(
        screen: const Center(child: Text('Search')),
        activeIcon: const Icon(Icons.search),
        title: 'Search',
      ),
      TBottomNavigationItem(
        screen: const Center(child: Text('Profile')),
        activeIcon: const Icon(Icons.person),
        title: 'Profile',
      ),
    ],
    navBarBuilder: (config) => TNavbarStyle.fixed4(context, config, null),
    onTabChanged: (index) {
      // Handle tab change
    },
  ),
);
```

## API

### `TBottomNavigation`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `tabs` | `List<TBottomNavigationItem>` | required | Destinations shown in the bar. |
| `navBarBuilder` | `Widget Function(NavBarConfig)` | required | Builds the nav bar; use a `TNavbarStyle` helper. |
| `backgroundColor` | `Color?` | `theme.popover` | Bar background color. |
| `navBarHeight` | `double` | `60.0` | Nav bar height parameter (accepted by the API). |
| `onTabChanged` | `void Function(int)?` | `null` | Called with the selected tab index. |

### `TBottomNavigationItem`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `screen` | `Widget` | required | Content for the tab. |
| `activeIcon` | `Widget` | required | Icon shown when selected. |
| `inactiveIcon` | `Widget?` | `null` | Icon shown when unselected (falls back to active icon). |
| `title` | `String` | required | Tab label. |
| `activeForegroundColor` | `Color?` | theme default | Selected icon/label color. |
| `inactiveForegroundColor` | `Color?` | theme default | Unselected icon/label color. |

### `TNavbarStyle`

- `style3(context, config, backgroundColor?)`
- `fixed3(context, config, backgroundColor?)`
- `fixed4(context, config, backgroundColor?)`
- `fixed5(context, config, activeColor?, backgroundColor?)`
- `floating3(context, config, activeColor?, backgroundColor?)`
- `floating4(context, config, activeColor?, backgroundColor?)`
- `floating5(context, config, activeColor?, backgroundColor?)`

### `TBottomNavigationHelper`

- `jumpToTab(int index, BuildContext? context)`
- `getCurrentIndex({BuildContext? context})`
- `pushNewScreen(context, screen: ..., withNavBar: false, ...)`
- `pushNewScreenWithNavBar(context, route)`
- `pushNewScreenWithoutNavBar(context, route)`
- `pushScreenWithNavBar(context, screen)`
- `pushScreenWithoutNavBar(context, screen)`
- `pushReplacementWithNavBar(context, route, {result})`
- `pushReplacementWithoutNavBar(context, route, {result})`
- `popScreen(context)`

## Variants

### Floating style

```dart
TBottomNavigation(
  tabs: tabs,
  navBarBuilder: (config) =>
      TNavbarStyle.floating5(context, config, null, null),
  navBarHeight: 70,
  onTabChanged: (index) {},
);
```

### Programmatic navigation

```dart
TBottomNavigationHelper().jumpToTab(1, context);
await TBottomNavigationHelper().pushScreenWithNavBar(
  context,
  const DetailScreen(),
);
final currentIndex = TBottomNavigationHelper().getCurrentIndex(context: context);
```

## Behavior & States

- Each tab keeps its own navigation stack.
- `TBottomNavigation` creates and disposes its internal controller; tabs reset when the widget is
  removed.
- `TBottomNavigationHelper` stores the most recent controller statically; in multi-nav tests or
  multiple instances, pass `context` to `jumpToTab`/`getCurrentIndex` so it finds the nearest
  `TBottomNavigationState`.
- `jumpToTab` throws if no controller or ancestor `TBottomNavigation` is found.

## Accessibility

- Every tab needs a short `title`; it is used as the visible label and semantic label.
- Keep 3–5 tabs and avoid truncated labels.
- Provide `inactiveIcon` for clearer state distinction; do not rely on color alone.

## Related Components

- [Tab](tab.md) — in-page horizontal tabs.
- [Header](header.md) — top app bar for screens inside tabs.
- [Breadcrumbs](breadcrumbs.md) — hierarchical location trails.

## UI Preview

Run `example/lib/navigation/bottom_navigation_screen.dart` and
`example/lib/bottom_navigation_sample/bottom_navigation_sample.dart`. No preview GIF is committed
under `doc/assets/bottom_navigation/` yet.
