# Avatar

## Overview

`TAvatar` displays a user or entity as an icon, text initials, or a network image, with optional
notification counts and online presence indicators.

## Features

- Content sources: `icon`, `text` initials, or `imageUrl`.
- Predefined sizes (`AvatarSize.small`, `medium`, `large`) or an explicit `size`.
- Shapes: `AvatarShape.circle` and `AvatarShape.roundedSquare`.
- Types: `AvatarType.general`, `AvatarType.notification`, `AvatarType.online`.
- Network image loading/error widgets are customizable.
- Theme-aware text styling and background color override.

## When to Use

- Use in profile headers, contact lists, comments, and activity rows.
- Use `AvatarType.notification` to show an unread count and `AvatarType.online` for presence.
- Avoid using an avatar as the only label for a destructive or important action without text.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    TAvatar(
      icon: Icon(Icons.account_circle, color: theme.mutedForeground),
      predefinedSize: AvatarSize.large,
      backgroundColor: theme.muted,
    ),
    TAvatar(
      text: 'IU',
      predefinedSize: AvatarSize.large,
      backgroundColor: theme.primary,
      textStyle: TFontBold.body(context).copyWith(color: theme.primaryForeground),
    ),
    TAvatar(
      imageUrl: 'https://randomuser.me/api/portraits/women/1.jpg',
      predefinedSize: AvatarSize.large,
      backgroundColor: theme.muted,
    ),
  ],
);
```

## API

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `size` | `double?` | derived from predefined size | Explicit diameter/side length. |
| `predefinedSize` | `AvatarSize?` | medium fallback | `small`, `medium`, or `large`. |
| `type` | `AvatarType` | `AvatarType.general` | `general`, `notification`, or `online`. |
| `shape` | `AvatarShape` | `AvatarShape.circle` | `circle` or `roundedSquare`. |
| `icon` | `Widget?` | `null` | Icon content when no image/text is supplied. |
| `imageUrl` | `String?` | `null` | Network image URL. |
| `text` | `String?` | `null` | Initials; uppercased and trimmed by the component. |
| `backgroundColor` | `Color` | `Colors.grey` | Background behind icon/image/initials. |
| `textStyle` | `TextStyle?` | auto-scaled | Style for initials. |
| `notificationCount` | `int?` | `null` | Badge count used with `AvatarType.notification`. |
| `errorIcon` | `Widget?` | default error icon | Shown when the network image fails. |
| `loadingIndicator` | `Widget?` | default spinner | Shown while the network image loads. |

## Variants

### Notification badge

```dart
TAvatar(
  text: 'IU',
  predefinedSize: AvatarSize.medium,
  type: AvatarType.notification,
  notificationCount: 3,
  backgroundColor: theme.primary,
);
```

### Online indicator

```dart
TAvatar(
  imageUrl: 'https://randomuser.me/api/portraits/women/1.jpg',
  predefinedSize: AvatarSize.medium,
  type: AvatarType.online,
);
```

### Rounded square with custom size

```dart
TAvatar(
  text: 'TL',
  size: 56,
  shape: AvatarShape.roundedSquare,
  backgroundColor: theme.secondary,
);
```

## Behavior & States

- **Image loading**: shows `loadingIndicator` until the image resolves.
- **Image error**: shows `errorIcon` when the URL fails.
- **Notification**: `notificationCount` renders as an overlay badge when `type` is
  `AvatarType.notification`.
- **Online**: `type: AvatarType.online` shows a presence dot.
- **Sizing**: `size` overrides `predefinedSize`; text size scales with the avatar.

## Accessibility

- Provide meaningful context near the avatar (for example, the user's name in the adjacent row).
- For standalone avatars, add `Semantics(label: 'User name')` around `TAvatar` because initials and
  images have no spoken name by default.
- Keep the minimum avatar target large enough when it is tappable (wrap in a ≥48dp hit target).

## Related Components

- [Badge](badge.md) — standalone status labels.
- [Header](header.md) — homepage header supports a `leadingAvatar`.
- [Tile](tile.md) — rows commonly pair a tile with an avatar prefix.

## UI Preview

Run `example/lib/data_presentation/avatar_screen.dart`. No preview GIF is committed under
`doc/assets/avatar/` yet.
