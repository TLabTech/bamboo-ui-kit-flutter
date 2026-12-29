import 'package:material_ui/material_ui.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

Widget _app(Widget badge) {
  return BlocProvider<TThemeManager>(
    create: (_) => TThemeManager(),
    child: MaterialApp(
      home: Scaffold(body: Center(child: badge)),
    ),
  );
}

void main() {
  group('TBadge', () {
    testWidgets('renders label only when leading is omitted', (tester) async {
      await tester.pumpWidget(_app(const TBadge.primary(label: 'Badge')));

      expect(find.text('Badge'), findsOneWidget);
      expect(
        find.descendant(of: find.byType(TBadge), matching: find.byType(Row)),
        findsNothing,
      );
    });

    testWidgets('renders leading widget beside the label', (tester) async {
      await tester.pumpWidget(
        _app(
          const TBadge(
            label: 'GA approval',
            leading: Icon(Icons.check, size: 10),
            backgroundColor: Color(0xFFFFF4E5),
            textColor: Color(0xFFD97706),
          ),
        ),
      );

      expect(find.text('GA approval'), findsOneWidget);
      expect(find.byIcon(Icons.check), findsOneWidget);

      final row = tester.widget<Row>(
        find.descendant(of: find.byType(TBadge), matching: find.byType(Row)),
      );
      expect(row.spacing, 4);

      final iconRect = tester.getRect(find.byIcon(Icons.check));
      final labelRect = tester.getRect(find.text('GA approval'));
      expect(iconRect.right, lessThanOrEqualTo(labelRect.left));
    });

    testWidgets('all named constructors forward the leading widget', (
      tester,
    ) async {
      await tester.pumpWidget(
        _app(
          const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TBadge.primary(label: 'primary', leading: Icon(Icons.check)),
              TBadge.secondary(label: 'secondary', leading: Icon(Icons.check)),
              TBadge.outline(label: 'outline', leading: Icon(Icons.check)),
              TBadge.destructive(
                label: 'destructive',
                leading: Icon(Icons.check),
              ),
              TBadge.general(label: 'general', leading: Icon(Icons.check)),
            ],
          ),
        ),
      );

      expect(find.byIcon(Icons.check), findsNWidgets(5));
    });
  });
}
