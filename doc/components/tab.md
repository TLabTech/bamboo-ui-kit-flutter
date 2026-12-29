# Tabs

## Overview

`TTabs` renders a horizontal segmented tab bar driven by a `TabController`. It reports tab changes
through `onTabSelected` and supports custom colors.

## Features

- Works with standard `TabController` animations.
- Theme-aware default colors for active/inactive backgrounds and text.
- Per-instance color overrides.
- Initial index selection.
- Rounded segmented container styling.

## When to Use

- Use for switching between peer sections within the same screen.
- Use [Bottom Navigation](bottom_navigation.md) for top-level destinations.
- Use [Breadcrumbs](breadcrumbs.md) for hierarchical navigation.
- Avoid using tabs for sequential steps; use [Stepper](stepper.md) or a wizard flow.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
class MyTabsScreen extends StatefulWidget {
  const MyTabsScreen({super.key});

  @override
  State<MyTabsScreen> createState() => _MyTabsScreenState();
}

class _MyTabsScreenState extends State<MyTabsScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(
    length: 3,
    vsync: this,
  );

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TTabs(
          controller: _tabController,
          tabs: const ['Overview', 'Activity', 'Settings'],
          onTabSelected: (index) {},
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: const [
              Center(child: Text('Overview')),
              Center(child: Text('Activity')),
              Center(child: Text('Settings')),
            ],
          ),
        ),
      ],
    );
  }
}
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `controller` | `TabController` | required | Drives the active tab; `controller.length` must match `tabs.length`. |
| `tabs` | `List<String>` | required | Visible tab labels. |
| `onTabSelected` | `Function(int)` | required | Called when a tab is selected. |
| `initialIndex` | `int` | `0` | Index highlighted on first build. |
| `backgroundColor` | `Color?` | theme muted/container | Outer bar background. |
| `activeColor` | `Color?` | theme primary | Active tab background. |
| `inactiveColor` | `Color?` | theme background | Inactive tab background. |
| `activeTextColor` | `Color?` | `theme.primaryForeground` | Active label color. |
| `inactiveTextColor` | `Color?` | `theme.mutedForeground` | Inactive label color. |

## Variants

### Custom colors

```dart
TTabs(
  controller: _tabController,
  tabs: const ['Day', 'Week', 'Month'],
  backgroundColor: theme.muted,
  activeColor: theme.secondary,
  activeTextColor: theme.secondaryForeground,
  inactiveTextColor: theme.mutedForeground,
  onTabSelected: (index) {},
);
```

## Behavior & States

- Listens to `controller.animation`; the highlighted tab updates as the animation settles.
- `onTabSelected` is invoked for tab taps handled by `TTabs`; keep it in sync with your
  `TabBarView` if you need side effects.
- `TTabs` does not dispose the controller; the owning `State` must dispose it.
- Changing the controller instance re-attaches listeners automatically.

## Accessibility

- Tab labels should be short and unique.
- `TabController`/tab interactions provide standard semantics; ensure the tab labels describe the
  content.
- Do not rely on color alone; active state also uses background/text contrast.

## Related Components

- [Bottom Navigation](bottom_navigation.md) — top-level app destinations.
- [Header](header.md) — app bar above tab content.
- [Stepper](stepper.md) — sequential progress.

## UI Preview

Run `example/lib/navigation/tabs_screen.dart`. No preview GIF is committed under
`doc/assets/tab/` yet.
