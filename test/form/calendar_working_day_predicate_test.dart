import 'package:material_ui/material_ui.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

final _holiday = DateTime(2027, 1, 5);

bool _isWorkingDay(DateTime day) =>
    day.weekday != DateTime.saturday &&
    day.weekday != DateTime.sunday &&
    !(day.year == _holiday.year &&
        day.month == _holiday.month &&
        day.day == _holiday.day);

Widget _app(TCalendar calendar) {
  return BlocProvider<TThemeManager>(
    create: (_) => TThemeManager(),
    child: MaterialApp(home: Scaffold(body: calendar)),
  );
}

void main() {
  group('TCalendar workingDayPredicate', () {
    testWidgets('counts only days accepted by the predicate', (tester) async {
      final key = GlobalKey<TCalendarState>();

      await tester.pumpWidget(
        _app(
          TCalendar(
            key: key,
            initialDate: DateTime(2027, 1, 4),
            firstDay: DateTime(2027, 1, 1),
            lastDay: DateTime(2027, 12, 31),
            selectionMode: SelectionMode.range,
            maxWorkingDays: 3,
            workingDayPredicate: _isWorkingDay,
            selectableDayPredicate: _isWorkingDay,
          ),
        ),
      );

      // Jan 4, 6, 7 are the 3 working days; the Jan 5 holiday is not counted.
      key.currentState!.selectDateRange(
        DateTime(2027, 1, 4),
        DateTime(2027, 1, 7),
      );
      await tester.pump();

      expect(key.currentState!.rangeStart, DateTime(2027, 1, 4));
      expect(key.currentState!.rangeEnd, DateTime(2027, 1, 7));

      // Jan 8 would be a 4th working day, so the range is trimmed at Jan 7.
      key.currentState!.selectDateRange(
        DateTime(2027, 1, 4),
        DateTime(2027, 1, 8),
      );
      await tester.pump();

      expect(key.currentState!.rangeStart, DateTime(2027, 1, 4));
      expect(key.currentState!.rangeEnd, DateTime(2027, 1, 7));
      expect(
        key.currentState!.selectedDates,
        isNot(contains(DateTime(2027, 1, 8))),
      );
    });

    testWidgets('keeps Monday-Friday counting when predicate is omitted', (
      tester,
    ) async {
      final key = GlobalKey<TCalendarState>();

      await tester.pumpWidget(
        _app(
          TCalendar(
            key: key,
            initialDate: DateTime(2027, 1, 4),
            firstDay: DateTime(2027, 1, 1),
            lastDay: DateTime(2027, 12, 31),
            selectionMode: SelectionMode.range,
            maxWorkingDays: 3,
          ),
        ),
      );

      // Jan 4-7 is 4 Mon-Fri days, so the range is trimmed to Jan 6.
      key.currentState!.selectDateRange(
        DateTime(2027, 1, 4),
        DateTime(2027, 1, 7),
      );
      await tester.pump();

      expect(key.currentState!.rangeStart, DateTime(2027, 1, 4));
      expect(key.currentState!.rangeEnd, DateTime(2027, 1, 6));
    });
  });
}
