# Accordion

## Overview

`TAccordion` is a collapsible panel for hiding or revealing related content, such as advanced
settings, FAQs, or nested detail sections.

## Features

- Expand/collapse with animated rotation of the default trailing chevron.
- Optional custom `trailing` widget and `titleStyle`.
- Optional border/decoration via `enableDecoration`, `decoration`, `borderColor`, and `borderWidth`.
- Optional divider between content and the next section (`showDivider`).
- Supports nesting accordions for hierarchical content.
- Theme-aware through `TThemeManager` and `TFontRegular`/`TFontBold`.

## When to Use

- Use for secondary content that does not need to be visible at all times.
- Use to group long forms or settings into sections.
- Avoid using multiple nested accordions when a [Tile group](tile_group.md) or dedicated screen
  would be clearer.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TAccordion(
  title: 'Shipping details',
  initiallyExpanded: true,
  showDivider: false,
  titleStyle: TFontBold.headline(context),
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Text(
      'Orders ship within 2 business days.',
      style: TFontRegular.body(context),
    ),
  ),
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | required | Header label always visible. |
| `child` | `Widget?` | required | Content revealed when expanded. |
| `initiallyExpanded` | `bool` | `false` | Starts the panel expanded. |
| `borderColor` | `Color?` | theme border | Border color when decoration is enabled. |
| `borderWidth` | `double` | `0.5` | Border width. |
| `showDivider` | `bool` | `true` | Shows a divider below the expanded content. |
| `enableDecoration` | `bool` | `false` | Applies border/decoration around the panel. |
| `decoration` | `BoxDecoration?` | `null` | Full custom decoration; overrides defaults when provided. |
| `trailing` | `Widget?` | default chevron | Custom trailing icon. The rotation animation is applied by the component. |
| `titleStyle` | `TextStyle?` | `TFontBold.body(context)` | Style for the header text. |
| `padding` | `EdgeInsets?` | `null` | Padding applied inside the accordion. |

## Variants

### Default (collapsed)

```dart
TAccordion(
  title: 'Advanced settings',
  child: Text('Hidden content'),
);
```

### Expanded with custom trailing icon

```dart
TAccordion(
  title: 'Billing address',
  initiallyExpanded: true,
  enableDecoration: true,
  trailing: const Icon(Icons.expand_more),
  child: const Padding(
    padding: EdgeInsets.all(16),
    child: Text('Address details'),
  ),
);
```

## Behavior & States

- **Collapsed**: only `title` and trailing icon are visible.
- **Expanded**: `child` is shown below the title; the default trailing icon rotates.
- **Disabled**: not supported; hide or replace the component when interaction is unavailable.

## Accessibility

- The entire header is the tap target; keep titles descriptive and concise.
- Screen readers read the title text; do not rely on the chevron orientation alone to convey state.
- Ensure nested interactive controls inside `child` have their own labels.

## Related Components

- [Tile & Tile Group](tile.md) — list rows and selectable groups.
- [Title Section](title_section.md) — section header with an action.
- [Dialog](dialog.md) — focused confirmation instead of inline expansion.

## UI Preview

Run `example/lib/data_presentation/accordion_screen.dart`. No preview GIF is committed under
`doc/assets/accordion/` yet.
