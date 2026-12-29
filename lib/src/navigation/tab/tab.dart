import 'package:material_ui/material_ui.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TTabs extends StatefulWidget {
  final TabController controller;
  final List<String> tabs;
  final Function(int) onTabSelected;
  final int initialIndex;
  final Color? backgroundColor;
  final Color? activeColor;
  final Color? inactiveColor;
  final Color? activeTextColor;
  final Color? inactiveTextColor;

  const TTabs({
    super.key,
    required this.controller,
    required this.tabs,
    required this.onTabSelected,
    this.initialIndex = 0,
    this.backgroundColor,
    this.activeColor,
    this.inactiveColor,
    this.activeTextColor,
    this.inactiveTextColor,
  });

  @override
  State<TTabs> createState() => _TTabsState();
}

class _TTabsState extends State<TTabs> {
  int selectedIndex = 0;
  Animation<double>? _animation;

  @override
  void initState() {
    super.initState();
    selectedIndex = widget.initialIndex;
    _attachAnimationListener();
  }

  @override
  void didUpdateWidget(TTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      _detachAnimationListener();
      _attachAnimationListener();
    }
  }

  @override
  void dispose() {
    _detachAnimationListener();
    super.dispose();
  }

  void _attachAnimationListener() {
    _animation = widget.controller.animation;
    _animation?.addListener(_handleAnimationTick);
  }

  void _detachAnimationListener() {
    _animation?.removeListener(_handleAnimationTick);
    _animation = null;
  }

  void _handleAnimationTick() {
    final animation = _animation;
    if (!mounted || animation == null) {
      return;
    }
    final newIndex = animation.value.round();
    if (newIndex != selectedIndex &&
        newIndex >= 0 &&
        newIndex < widget.tabs.length) {
      setState(() {
        selectedIndex = newIndex;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<TThemeManager>().state;
    Color activeTextColor = theme.primaryForeground;
    Color inactiveTextColor = theme.mutedForeground;

    if (widget.activeTextColor != null) {
      activeTextColor = widget.activeTextColor!;
    }

    if (widget.inactiveTextColor != null) {
      inactiveTextColor = widget.inactiveTextColor!;
    }

    return Container(
      padding: EdgeInsets.all(4.0),
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? theme.accent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(widget.tabs.length, (index) {
          final isSelected = index == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
                widget.controller.animateTo(index);
                widget.onTabSelected(index);
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? widget.activeColor ?? theme.primary
                      : widget.inactiveColor ?? theme.accent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    widget.tabs[index],
                    style: TFontRegular.subHeadline(context).copyWith(
                      color: isSelected ? activeTextColor : inactiveTextColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
