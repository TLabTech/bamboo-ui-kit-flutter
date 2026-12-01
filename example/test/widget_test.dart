// Smoke test for the Bamboo UI Kit example app.
//
// Verifies that the app boots with the kit's theme providers and lands on the
// login screen.

import 'package:example/main.dart';
import 'package:example/screens/login_screen.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app boots into the login screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      BlocProvider<TThemeManager>(
        create: (_) => TThemeManager(),
        child: const TThemeProvider(child: MyApp()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Bamboo UI Kit'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });
}
