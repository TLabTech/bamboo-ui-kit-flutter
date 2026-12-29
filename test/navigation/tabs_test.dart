import 'package:material_ui/material_ui.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _TabsHost extends StatefulWidget {
  const _TabsHost({required this.onTabSelected});

  final ValueChanged<int> onTabSelected;

  @override
  State<_TabsHost> createState() => _TabsHostState();
}

class _TabsHostState extends State<_TabsHost> with TickerProviderStateMixin {
  late TabController controller;
  final List<TabController> _controllers = [];
  bool showTabs = true;

  @override
  void initState() {
    super.initState();
    controller = _newController();
  }

  TabController _newController() {
    final controller = TabController(length: 2, vsync: this);
    _controllers.add(controller);
    return controller;
  }

  void hideTabs() => setState(() => showTabs = false);

  void swapController() {
    setState(() => controller = _newController());
  }

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: showTabs
          ? TTabs(
              controller: controller,
              tabs: const ['Tab 0', 'Tab 1'],
              onTabSelected: widget.onTabSelected,
            )
          : const SizedBox.shrink(),
    );
  }
}

Widget _app(_TabsHost host) {
  return BlocProvider<TThemeManager>(
    create: (_) => TThemeManager(),
    child: MaterialApp(home: host),
  );
}

BoxDecoration _tabDecoration(WidgetTester tester, String label) {
  final container = tester.widget<AnimatedContainer>(
    find.ancestor(
      of: find.text(label),
      matching: find.byType(AnimatedContainer),
    ),
  );
  return container.decoration! as BoxDecoration;
}

void main() {
  group('TTabs', () {
    testWidgets('does not call setState after unmounting mid-animation', (
      tester,
    ) async {
      await tester.pumpWidget(_app(const _TabsHost(onTabSelected: _noop)));

      final host = tester.state<_TabsHostState>(find.byType(_TabsHost));
      host.controller.animateTo(1);
      await tester.pump(const Duration(milliseconds: 100));

      host.hideTabs();
      await tester.pump();
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });

    testWidgets('tapping a tab reports selection and updates its style', (
      tester,
    ) async {
      final selected = <int>[];
      await tester.pumpWidget(_app(_TabsHost(onTabSelected: selected.add)));

      await tester.tap(find.text('Tab 1'));
      await tester.pumpAndSettle();

      expect(selected, [1]);
      expect(_tabDecoration(tester, 'Tab 1').color, TTheme.light().primary);
      expect(_tabDecoration(tester, 'Tab 0').color, TTheme.light().accent);
    });

    testWidgets('follows a replaced controller without leaking the old one', (
      tester,
    ) async {
      final selected = <int>[];
      await tester.pumpWidget(_app(_TabsHost(onTabSelected: selected.add)));

      final host = tester.state<_TabsHostState>(find.byType(_TabsHost));
      final oldController = host.controller;
      host.swapController();
      await tester.pump();

      host.controller.animateTo(1);
      await tester.pumpAndSettle();
      expect(_tabDecoration(tester, 'Tab 1').color, TTheme.light().primary);

      // The previous controller is no longer observed by TTabs.
      oldController.animateTo(1);
      await tester.pumpAndSettle();
      expect(_tabDecoration(tester, 'Tab 1').color, TTheme.light().primary);

      host.hideTabs();
      await tester.pump();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  });
}

void _noop(int _) {}
