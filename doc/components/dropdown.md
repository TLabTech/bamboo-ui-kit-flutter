# Dropdown

## Overview

Bamboo provides two dropdown widgets: `TDropdown<T>` for a simple themed
`DropdownButtonFormField`, and `TDropdownSearch<T>` for a searchable dropdown with a text field and
filtered list.

## Features

- `TDropdown<T>`: generic simple dropdown with themed border, optional hint, and custom
  `InputDecoration`.
- `TDropdownSearch<T>`: searchable dropdown with filtering, read-only mode, custom display text,
  and color overrides.
- Both are generic over the item type `T` and use `TThemeManager` colors.

## When to Use

- Use `TDropdown<T>` for short, fixed option lists.
- Use `TDropdownSearch<T>` when the list is long enough to need filtering.
- Use [Radio Group](radio_group.md) when there are few options and all should remain visible.
- Avoid dropdowns for 2–3 options; segmented controls or radio buttons are faster to scan.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TDropdown<String>(
  hintText: 'Select a fruit',
  value: selectedFruit,
  items: const ['Apple', 'Banana', 'Orange'],
  itemLabel: (item) => item,
  onChanged: (value) {
    // Update selectedFruit in setState
  },
);
```

## API

### `TDropdown<T>`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `List<T>` | required | Available options. |
| `onChanged` | `ValueChanged<T?>?` | required | Selection callback. |
| `itemLabel` | `String Function(T)` | required | Converts an item to its label. |
| `value` | `T?` | `null` | Currently selected item. |
| `hintText` | `String?` | `null` | Placeholder when no value is selected. |
| `padding` | `EdgeInsetsGeometry` | `EdgeInsets.symmetric(vertical: 8, horizontal: 16)` | Content padding of the default decoration. |
| `decoration` | `InputDecoration?` | `null` | Full custom decoration; takes precedence over defaults. |
| `borderColor` | `Color?` | `theme.border` | Default border color. |
| `borderWidth` | `double` | `1.0` | Default border width. |

### `TDropdownSearch<T>`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hint` | `String` | `''` | Text field hint. |
| `list` | `List<T>` | required | All options before filtering. |
| `value` | `T?` | required | Selected value (nullable). |
| `onChanged` | `Function(T)` | required | Called with the selected non-null item. |
| `textEditingController` | `TextEditingController` | required | Search field controller; dispose it in your State. |
| `displayText` | `String Function(T)` | required | Converts an item to its display label. |
| `readOnly` | `bool` | `false` | Prevents typing in the search field when `true`. |
| `borderColor` | `Color?` | theme border | Field border color. |
| `backgroundColor` | `Color?` | theme background | Field background color. |

## Variants

### Searchable dropdown

```dart
TDropdownSearch<String>(
  hint: 'Search city',
  list: const ['Jakarta', 'Bandung', 'Surabaya', 'Medan'],
  value: selectedCity,
  textEditingController: cityController,
  displayText: (item) => item,
  readOnly: false,
  onChanged: (item) {
    // Update selectedCity in setState
  },
);
```

### Custom decoration

```dart
TDropdown<String>(
  items: const ['Low', 'Medium', 'High'],
  value: priority,
  itemLabel: (item) => item,
  decoration: InputDecoration(
    labelText: 'Priority',
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
  ),
  onChanged: (value) {},
);
```

## Behavior & States

- `TDropdown` passes `value` to `DropdownButtonFormField` and relies on the parent to rebuild with
  the new selection from `onChanged`.
- `TDropdownSearch` filters `list` as the user types using `displayText`; it keeps its own
  controller/value notifier in sync when `list` or `value` changes.
- `TDropdownSearch` requires `value` (possibly `null`) and calls `onChanged` only with a non-null
  `T`.
- Always dispose `textEditingController` in `State.dispose()`.
- Validation/error states are not built in; use `TDropdown.decoration` for an `errorText` if needed.

## Accessibility

- Provide a visible `hintText`/`hint` or an external label describing the field.
- `TDropdown` uses the Material dropdown semantics; ensure `itemLabel` returns readable text.
- For `TDropdownSearch`, keep the search field labeled ("Search city") and make sure filtered
  results are readable by screen readers.

## Related Components

- [TextField](textfield.md) — free-form text input.
- [Radio Group](radio_group.md) — small option sets.
- [Checkbox Group](check_box_group.md) — multiple selections.

## UI Preview

No preview GIF or dedicated example screen is committed yet. Try the snippets in
`example/lib/form/` or add a dropdown screen under `example/lib/form/`.
