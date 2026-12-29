import 'package:material_ui/material_ui.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(PreferredSizeWidget header) {
  return BlocProvider<TThemeManager>(
    create: (_) => TThemeManager(),
    child: MaterialApp(home: Scaffold(appBar: header)),
  );
}

void main() {
  group('THeader subtitle', () {
    testWidgets('THeader.nested renders title and subtitle stacked', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          const THeader.nested(
            title: 'Room A',
            subtitle: 'Floor 3',
            enableCenterTitle: true,
          ),
        ),
      );

      expect(find.text('Room A'), findsOneWidget);
      expect(find.text('Floor 3'), findsOneWidget);

      final titleRect = tester.getRect(find.text('Room A'));
      final subtitleRect = tester.getRect(find.text('Floor 3'));
      expect(subtitleRect.top, greaterThanOrEqualTo(titleRect.bottom));

      final subtitle = tester.widget<Text>(find.text('Floor 3'));
      expect(subtitle.style?.color, TTheme.light().mutedForeground);
    });

    testWidgets('default THeader supports subtitle', (tester) async {
      await tester.pumpWidget(
        _app(
          const THeader(
            title: 'Placeholder',
            subtitle: 'Description',
            subtitleStyle: TextStyle(color: Color(0xFF123456)),
          ),
        ),
      );

      expect(find.text('Placeholder'), findsOneWidget);
      expect(find.text('Description'), findsOneWidget);
      final subtitle = tester.widget<Text>(find.text('Description'));
      expect(subtitle.style?.color, const Color(0xFF123456));
    });

    testWidgets('nested header without subtitle keeps single-line title', (
      tester,
    ) async {
      await tester.pumpWidget(_app(const THeader.nested(title: 'Only title')));

      expect(find.text('Only title'), findsOneWidget);
      expect(
        find.descendant(of: find.byType(THeader), matching: find.byType(Text)),
        findsOneWidget,
      );
    });
  });
}
