# Breadcrumbs

## Overview

`TBreadcrumbs` shows a horizontal trail of the user's location in a hierarchy and lets them navigate
back to ancestor pages.

## Features

- Items with `label` and/or `icon`.
- Truncation with an ellipsis when there are more than `maxVisibleItems` entries.
- Custom separator widget.
- Left-to-right or right-aligned direction (`BreadcrumbDirection.left` / `.right`).
- Horizontally scrollable when items overflow.

## When to Use

- Use on detail pages nested several levels deep (for example, Project / Settings / Members).
- Avoid using breadcrumbs as primary navigation on top-level tabs; use
  [Bottom Navigation](bottom_navigation.md) or [Tabs](tab.md) instead.
- Keep trails short; deep hierarchies should be simplified where possible.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TBreadcrumbs(
  items: [
    TBreadcrumbItem(
      label: 'Home',
      onTap: () {},
    ),
    TBreadcrumbItem(
      label: 'Navigation',
      onTap: () {},
    ),
    TBreadcrumbItem(
      label: 'Breadcrumbs',
      onTap: () {},
    ),
  ],
);
```

## API

### `TBreadcrumbs`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `List<TBreadcrumbItem>` | required | Trail from root to current page. Each item must have a label or icon. |
| `maxVisibleItems` | `int` | `10` | Maximum visible items before showing first + ellipsis + last items. |
| `separator` | `Widget` | `Icon(Icons.chevron_right, size: 16, color: Colors.grey)` | Widget placed between items. |
| `direction` | `BreadcrumbDirection` | `BreadcrumbDirection.left` | `.left` renders root-to-current; `.right` reverses and right-aligns. |

### `TBreadcrumbItem`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `label` | `String?` | `null` | Text label. |
| `icon` | `Widget?` | `null` | Leading icon. |
| `onTap` | `VoidCallback` | required | Navigation callback. |

## Variants

### Limit visible items

```dart
TBreadcrumbs(
  maxVisibleItems: 4,
  items: [
    TBreadcrumbItem(label: 'Home', onTap: () {}),
    TBreadcrumbItem(label: 'Workspace', onTap: () {}),
    TBreadcrumbItem(label: 'Projects', onTap: () {}),
    TBreadcrumbItem(label: 'Mobile', onTap: () {}),
    TBreadcrumbItem(label: 'Settings', onTap: () {}),
    TBreadcrumbItem(label: 'Members', onTap: () {}),
  ],
);
```

### Right direction

```dart
TBreadcrumbs(
  direction: BreadcrumbDirection.right,
  items: [
    TBreadcrumbItem(label: 'Home', onTap: () {}),
    TBreadcrumbItem(label: 'Section', onTap: () {}),
    TBreadcrumbItem(label: 'Current page', onTap: () {}),
  ],
);
```

### Custom separator and icons

```dart
TBreadcrumbs(
  separator: const Icon(Icons.slash, size: 14),
  items: [
    TBreadcrumbItem(
      icon: const Icon(Icons.home_outlined, size: 16),
      label: 'Home',
      onTap: () {},
    ),
    TBreadcrumbItem(label: 'Current', onTap: () {}),
  ],
);
```

## Behavior & States

- Empty `items` renders `SizedBox.shrink()`.
- An item without both `label` and `icon` throws `ArgumentError` during construction.
- The last item is rendered in the active style; all items still call their `onTap`.
- Overflow switches to first item + `...` + the last visible items.
- Layout is horizontally scrollable and does not wrap.

## Accessibility

- Use text labels where possible; icon-only items need surrounding context or semantics because
  `TBreadcrumbItem` has no semantic label field.
- Mark the current page item clearly in text; color/weight alone may not be announced.
- Ensure the trail remains readable at large font scales; the horizontal scroll prevents overflow.

## Related Components

- [Header](header.md) — page app bar with back navigation.
- [Bottom Navigation](bottom_navigation.md) — top-level destinations.
- [Tab](tab.md) — peer sections within a page.

## UI Preview

Run `example/lib/navigation/breadcrumbs_screen.dart`. No preview GIF is committed under
`doc/assets/breadcrumbs/` yet.
