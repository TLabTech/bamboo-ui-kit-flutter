import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Widget child) {
  return BlocProvider<TThemeManager>(
    create: (_) => TThemeManager(),
    child: MaterialApp(
      home: Scaffold(body: Center(child: child)),
    ),
  );
}

void main() {
  group('TDropdownSearch', () {
    testWidgets('opens under material_ui and reports the selected value', (
      tester,
    ) async {
      String? selected;
      final controller = TextEditingController();
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        _app(
          SizedBox(
            width: 320,
            child: TDropdownSearch<String>(
              hint: 'Pick a fruit',
              list: const ['Apple', 'Banana'],
              value: null,
              onChanged: (value) => selected = value,
              textEditingController: controller,
              displayText: (value) => value,
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.byType(DropdownButton2<String>), findsOneWidget);
      expect(find.text('Pick a fruit'), findsOneWidget);

      await tester.tap(find.byType(DropdownButton2<String>));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      await tester.tap(find.text('Banana').last);
      await tester.pumpAndSettle();

      expect(selected, 'Banana');
      expect(tester.takeException(), isNull);
    });
  });
}
