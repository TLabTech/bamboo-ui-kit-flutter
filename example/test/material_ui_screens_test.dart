// Runtime smoke coverage for the components affected by the material_ui
// migration: dropdown, bottom navigation, charts, and calendar.
//
// Each screen is pumped inside the kit's MaterialApp/theme, which is where the
// `debugCheckHasMaterial` / `debugCheckHasMaterialLocalizations` assertions
// would fire if a `flutter/material` widget leaked into the tree.

import 'package:example/chart/chart_screen.dart';
import 'package:example/form/calendar_screen.dart';
import 'package:example/navigation/bottom_navigation_screen.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return BlocProvider<TThemeManager>(
    create: (_) => TThemeManager(),
    child: TThemeProvider(
      child: MaterialApp(
        home: Scaffold(body: child),
      ),
    ),
  );
}

Future<void> _pumpScreen(WidgetTester tester, Widget screen) async {
  await tester.pumpWidget(_wrap(screen));
  await tester.pump();
  // Let syncfusion chart entry animations (fake timers) complete.
  await tester.pump(const Duration(seconds: 2));
  expect(tester.takeException(), isNull);
}

void main() {
  testWidgets('calendar screen renders', (tester) async {
    await _pumpScreen(tester, const CalendarScreen());
  });

  testWidgets('charts screen renders', (tester) async {
    await _pumpScreen(tester, const ChartScreen());
  });

  testWidgets('bottom navigation screen renders', (tester) async {
    await _pumpScreen(tester, const BottomNavigationScreen());
  });
}
