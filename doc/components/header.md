# Header

## Overview

`THeader` is a themed app bar implementing `PreferredSizeWidget`. It supports default, nested,
homepage, search, and brand layouts, plus a reusable `THeaderAction` for trailing/leading actions.

## Features

- Multiple header modes: default, nested, homepage, search, and brand.
- Configurable title, subtitle, center alignment, and back button.
- Optional `leadingAvatar`, `prefixAction`, and `suffixAction` list.
- Search mode with callbacks, autofocus, initial text, external `TextEditingController`, and clear
  callback.
- Brand mode for logo-centric layouts.
- Theme-aware colors and bottom accent color.

## When to Use

- Use the default constructor for most pushed pages with a back button.
- Use `.nested` for nested detail pages with a custom prefix action.
- Use `.homepage` for top-level screens with a leading avatar and actions.
- Use `.search` for search-only headers.
- Use `.brand` for splash/onboarding or brand-focused headers.
- Avoid using multiple different header modes on the same navigation level.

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
  appBar: THeader(
    title: 'Settings',
    subtitle: 'Account preferences',
    suffixAction: [
      THeaderAction(
        icon: const Icon(Icons.more_horiz),
        onPress: () {},
      ),
    ],
  ),
  body: const SizedBox.shrink(),
);
```

## API

### `THeader`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `String` | required (except `.search`/`.brand`) | Header title. |
| `titleStyle` | `TextStyle?` | theme default | Title style override. |
| `subtitle` | `String?` | `null` | Optional second line under the title. |
| `subtitleStyle` | `TextStyle?` | theme default | Subtitle style override. |
| `enableCenterTitle` | `bool` | `false` | Centers title/subtitle. |
| `isBackButtonEnabled` | `bool` | `true` | Shows back navigation when possible. |
| `leadingAvatar` | `Widget?` | `null` | Avatar replacing the leading slot (homepage). |
| `prefixAction` | `Widget?` | `null` | Custom leading action. |
| `suffixAction` | `List<Widget>?` | `null` | Trailing actions. |
| `backgroundColor` | `Color?` | theme default | Header background color. |
| `iconColor` | `Color?` | theme foreground | Back/action icon tint. |
| `bottomColor` | `Color?` | `null` | Optional bottom accent/border color. |
| `icon` | `Widget` | required (`.brand`) | Brand logo widget. |
| `hintText` | `String?` | `null` | Search field hint (`.search`). |
| `onChanged` | `Function(String)?` | `null` | Search text changed callback (`.search`). |
| `onSubmitted` | `Function(String)?` | `null` | Search submitted callback (`.search`). |
| `onCleared` | `VoidCallback?` | `null` | Called when search is cleared (`.search`). |
| `searchController` | `TextEditingController?` | `null` | External search controller (`.search`). |
| `searchInitialText` | `String?` | `null` | Initial search text (`.search`). |
| `searchAutofocus` | `bool` | `false` | Focuses the search field on open (`.search`). |
| `searchFieldBorderColor` | `Color?` | theme border | Search field border color (`.search`). |
| `searchFieldBackgroundColor` | `Color?` | theme default | Search field background (`.search`). |

Named constructors:

- `THeader({required title, ...})` — default page header.
- `THeader.nested({required title, ...})` — nested page header with `prefixAction`.
- `THeader.homepage({required title, ...})` — homepage header with `leadingAvatar`.
- `THeader.search({...})` — search header.
- `THeader.brand({required Widget icon, ...})` — brand layout with logo and actions.

### `THeaderAction`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `icon` | `Widget` | required | Icon widget. |
| `onPress` | `VoidCallback` | required | Tap callback. |
| `onLongPress` | `VoidCallback?` | `null` | Long-press callback. |
| `focusNode` | `FocusNode?` | `null` | Optional focus node. |

## Variants

### Nested

```dart
THeader.nested(
  title: 'Order details',
  prefixAction: const Icon(Icons.arrow_back),
  suffixAction: [
    THeaderAction(icon: const Icon(Icons.edit), onPress: () {}),
  ],
);
```

### Homepage

```dart
THeader.homepage(
  title: 'Good morning',
  subtitle: 'Welcome back',
  leadingAvatar: TAvatar(text: 'IU', predefinedSize: AvatarSize.small),
  suffixAction: [
    THeaderAction(icon: const Icon(Icons.notifications_none), onPress: () {}),
  ],
);
```

### Search

```dart
THeader.search(
  hintText: 'Search products',
  searchAutofocus: true,
  onChanged: (query) {},
  onSubmitted: (query) {},
  onCleared: () {},
);
```

### Brand

```dart
THeader.brand(
  icon: const FlutterLogo(size: 32),
  suffixAction: [
    THeaderAction(icon: const Icon(Icons.help_outline), onPress: () {}),
  ],
);
```

## Behavior & States

- Search mode manages its own controller unless `searchController` is provided; `onChanged`
  filters results in the parent, `onCleared` runs after clearing.
- The back button appears when `isBackButtonEnabled` is true and the route can pop.
- `THeaderAction` handles tap and long-press with an ink response; icon color is controlled by the
  header's `iconColor`.
- Header height adapts to whether a subtitle is present.

## Accessibility

- Provide a meaningful `title`; it is the main page announcement.
- Actions are icon-only by design: wrap each icon in a `Tooltip`/`Semantics` label
  ("Search", "Notifications") inside `THeaderAction.icon`.
- Search mode exposes a text field; keep `hintText` descriptive and ensure the clear action is
  reachable.
- Verify icon contrast against `backgroundColor` in both themes.

## Related Components

- [Bottom Navigation](bottom_navigation.md) — top-level tabs below headers.
- [Avatar](avatar.md) — used in homepage headers.
- [Breadcrumbs](breadcrumbs.md) — location trail below or within headers.

## UI Preview

Run `example/lib/navigation/header_screen.dart`. No preview GIF is committed under
`doc/assets/header/` yet.
