# Title Section

## Overview

`TTitleSection` is a compact section header with an optional icon, optional description, and a
trailing action—either a text button or a default overflow (`more_horiz`) icon.

## Features

- Title with single-line ellipsis and optional description.
- Optional leading icon.
- Trailing text action via `buttonText` or default more-horiz icon.
- Theme-aware colors and typography.

## When to Use

- Use above lists, cards, or form sections to introduce a group and offer a "See all" action.
- Avoid using it as the page app bar; use [Header](header.md) for that.
- Keep titles short; both title and description are single-line with ellipsis.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TTitleSection(
  title: 'Recent activity',
  description: 'Last 30 days',
  icon: const Icon(Icons.history),
  buttonText: 'See all',
  onPressed: () {
    // Navigate to full activity list
  },
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | required | Section title (single line, ellipsis). |
| `description` | `String?` | `null` | Supporting line under the title (single line, ellipsis). |
| `icon` | `Widget?` | `null` | Leading icon tinted with `theme.foreground`. |
| `onPressed` | `VoidCallback?` | `null` | Action callback for the trailing control. |
| `buttonText` | `String?` | `null` | Trailing text action; when `null`, shows `Icons.more_horiz`. |
| `buttonColor` | `Color?` | `theme.primary` | Color of the trailing text action. |

## Variants

### Default overflow action

```dart
TTitleSection(
  title: 'Payment methods',
  onPressed: () {},
);
```

### Description only

```dart
TTitleSection(
  title: 'Team members',
  description: '12 active',
);
```

## Behavior & States

- Without `buttonText`, the trailing area shows the `more_horiz` icon; with `buttonText`, it shows
  the text label.
- The trailing control is always tappable and calls `onPressed`; if `onPressed` is `null`, taps do
  nothing.
- Title and description are horizontally constrained in the remaining space and truncated with an
  ellipsis if too long.
- No disabled or loading state is exposed.

## Accessibility

- Provide a descriptive `title`; it is announced as text.
- When using the default `more_horiz` icon, the action has no spoken label—use `buttonText` or wrap
  the section in appropriate semantics if the action matters.
- Keep the trailing action's intent clear from surrounding context.

## Related Components

- [Header](header.md) — page-level app bar.
- [Accordion](accordion.md) — collapsible sections.
- [Tile](tile.md) — rows inside the section.

## UI Preview

Run `example/lib/navigation/tittle_section_screen.dart`. No preview GIF is committed under
`doc/assets/title_section/` yet.
