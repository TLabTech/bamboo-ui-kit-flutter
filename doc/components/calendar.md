# Calendar

## Overview

`TCalendar` is a themeable date picker for selecting a single date, multiple dates, or a date range,
with optional event markers, selectable-day rules, range limits, and programmatic navigation.

## Features

- Selection modes: `SelectionMode.single`, `SelectionMode.multi`, `SelectionMode.range`.
- Event markers via `EventData` and tap handling via `onEventTap`.
- Range limits: `maxRangeLength` (calendar days) and `maxWorkingDays`.
- Custom working-day predicate (defaults to Monday–Friday).
- Disabling dates via `selectableDayPredicate`.
- Year/month navigation and compact month/year pickers.
- Programmatic control through `GlobalKey<TCalendarState>`: jump/animate, select/clear dates.

## When to Use

- Use for booking, scheduling, reporting periods, or any date/range selection with custom rules.
- Avoid using a full calendar for simple date-of-birth fields where a compact date field or picker
  suffices.

## Import

```dart
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:material_ui/material_ui.dart';
```

> Snippets assume `context` is a `BuildContext` inside `build()` and `theme` is
> `TThemeProvider.of(context)`. See [Documentation index](../README.md#read-this-first-humans-and-ai).

## Usage Example

```dart
TCalendar(
  firstDay: DateTime(2026, 1, 1),
  lastDay: DateTime(2026, 12, 31),
  initialDate: DateTime(2026, 12, 29),
  selectionMode: SelectionMode.range,
  maxRangeLength: 14,
  events: [
    EventData(
      date: DateTime(2026, 12, 29),
      title: 'Team review',
      description: 'Quarterly planning',
    ),
  ],
  onSelectionChanged: (dates) {
    // Handle selected dates
  },
  onEventTap: (event) {
    // Handle event tap
  },
);
```

## API

### `TCalendar`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `events` | `List<EventData>` | `const []` | Event markers displayed on dates. |
| `onEventTap` | `Function(EventData)?` | `null` | Called when an event marker is tapped. |
| `onSelectionChanged` | `Function(Set<DateTime>)?` | `null` | Called with the updated selection. |
| `selectionMode` | `SelectionMode` | `SelectionMode.single` | `single`, `multi`, or `range`. |
| `initialDate` | `DateTime?` | `null` | Initially focused/selected date. |
| `firstDay` | `DateTime` | required | Earliest navigable date. |
| `lastDay` | `DateTime` | required | Latest navigable date. |
| `maxRangeLength` | `int?` | `null` | Maximum number of calendar days in a range. |
| `maxWorkingDays` | `int?` | `null` | Maximum number of working days in a range. |
| `selectableDayPredicate` | `bool Function(DateTime)?` | `null` | Return `false` to dim and disable a date. |
| `workingDayPredicate` | `bool Function(DateTime)?` | Mon–Fri | Defines working days used by `maxWorkingDays`. |

### `EventData`

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `date` | `DateTime` | required | Date the event marker belongs to. |
| `title` | `String` | required | Event title. |
| `description` | `String?` | `null` | Optional event detail. |
| `startTime` | `DateTime?` | `null` | Optional start time. |
| `endTime` | `DateTime?` | `null` | Optional end time. |

### `TCalendarState` (via `GlobalKey<TCalendarState>`)

Methods: `jumpToDate`, `animateToDate`, `jumpToAndSelectDate`, `animateToAndSelectDate`,
`selectDate`, `selectDates`, `selectDateRange`, `updateSelection`, `clearSelection`.
Read-only getters: `selectedDates`, `selectedDate`, `rangeStart`, `rangeEnd`.

## Variants

### Single date with disabled days

```dart
TCalendar(
  firstDay: DateTime(2026, 1, 1),
  lastDay: DateTime(2026, 12, 31),
  selectableDayPredicate: (date) => date.weekday != DateTime.sunday,
);
```

### Multiple dates

```dart
TCalendar(
  firstDay: DateTime(2026, 1, 1),
  lastDay: DateTime(2026, 12, 31),
  selectionMode: SelectionMode.multi,
  onSelectionChanged: (dates) {},
);
```

### Programmatic control

```dart
final calendarKey = GlobalKey<TCalendarState>();

TCalendar(
  key: calendarKey,
  firstDay: DateTime(2026, 1, 1),
  lastDay: DateTime(2026, 12, 31),
  selectionMode: SelectionMode.range,
);

// Later:
calendarKey.currentState?.jumpToAndSelectDate(DateTime(2026, 6, 15));
calendarKey.currentState?.clearSelection();
```

## Behavior & States

- Tapping a selectable date updates the internal selection and calls `onSelectionChanged`.
- Disabled dates (predicate returns `false`) cannot be selected.
- In range mode, selection applies `maxRangeLength` and `maxWorkingDays`, trimming/adjusting the
  range accordingly.
- Switching months/years updates the focused view; year navigation is bounded by `firstDay` and
  `lastDay`.
- `selectDate`/`selectDates`/`selectDateRange` reject non-selectable dates where applicable.

## Accessibility

- Day cells are tappable text; ensure the calendar is surrounded by a visible label describing the
  field ("Check-in date").
- Event markers are visual; include important event information in text outside the calendar when
  it affects decisions.
- Verify contrast for selected, disabled, and event-highlighted dates in both themes.

## Related Components

- [TextField](textfield.md) — compact date input alongside or instead of a calendar.
- [Dialog](dialog.md) — wrap a calendar in a modal picker if needed.
- [Tile](tile.md) — display the chosen date summary.

## UI Preview

Run `example/lib/form/calendar_screen.dart`. No preview GIF is committed under
`doc/assets/calendar/` yet.
