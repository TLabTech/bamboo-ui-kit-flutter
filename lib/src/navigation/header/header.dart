import 'package:material_ui/material_ui.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bamboo_ui_kit/gen/assets.gen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

enum HeaderType { defaultType, nested, homepage, search, brand }

class THeader extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final TextStyle? titleStyle;
  final String? subtitle;
  final TextStyle? subtitleStyle;
  final String? hintText;
  final bool enableCenterTitle;
  final bool isBackButtonEnabled;
  final Widget? leadingAvatar;
  final Widget? prefixAction;
  final List<Widget>? suffixAction;
  final Color? backgroundColor;
  final Color? iconColor;
  final Color? bottomColor;
  final HeaderType headerType;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;

  /// Dipanggil setelah tombol ✕ mengosongkan field (varian `search`).
  final VoidCallback? onCleared;

  /// Controller eksternal; bila null header membuat sendiri (varian `search`).
  final TextEditingController? searchController;

  /// Teks awal field bila `searchController` null (varian `search`).
  final String? searchInitialText;

  /// Fokus otomatis ke field saat dibangun (varian `search`).
  final bool searchAutofocus;

  /// Warna border field varian `search`; null = tanpa border (perilaku 0.0.5).
  final Color? searchFieldBorderColor;

  /// Latar field varian `search`; null = `theme.accent`, atau
  /// `theme.background` saat [searchFieldBorderColor] diisi.
  final Color? searchFieldBackgroundColor;

  final Widget icon;

  const THeader({
    super.key,
    required this.title,
    this.titleStyle,
    this.subtitle,
    this.subtitleStyle,
    this.enableCenterTitle = false,
    this.suffixAction,
    this.backgroundColor,
    this.iconColor,
    this.bottomColor,
  }) : headerType = HeaderType.defaultType,
       isBackButtonEnabled = false,
       leadingAvatar = null,
       prefixAction = null,
       hintText = null,
       onChanged = null,
       onSubmitted = null,
       onCleared = null,
       searchController = null,
       searchInitialText = null,
       searchAutofocus = false,
       searchFieldBorderColor = null,
       searchFieldBackgroundColor = null,
       icon = const Icon(Icons.home, color: Colors.white);

  const THeader.nested({
    super.key,
    required this.title,
    this.titleStyle,
    this.subtitle,
    this.subtitleStyle,
    this.enableCenterTitle = false,
    this.suffixAction,
    this.backgroundColor,
    this.prefixAction,
    this.iconColor,
    this.bottomColor,
  }) : headerType = HeaderType.nested,
       leadingAvatar = null,
       isBackButtonEnabled = true,
       hintText = null,
       onChanged = null,
       onSubmitted = null,
       onCleared = null,
       searchController = null,
       searchInitialText = null,
       searchAutofocus = false,
       searchFieldBorderColor = null,
       searchFieldBackgroundColor = null,
       icon = const Icon(Icons.arrow_back_ios, color: Colors.white);

  const THeader.homepage({
    super.key,
    required this.title,
    this.titleStyle,
    this.subtitle,
    this.subtitleStyle,
    this.enableCenterTitle = false,
    this.leadingAvatar,
    this.suffixAction,
    this.backgroundColor,
    this.prefixAction,
    this.bottomColor,
  }) : headerType = HeaderType.homepage,
       isBackButtonEnabled = false,
       hintText = null,
       onChanged = null,
       iconColor = null,
       onSubmitted = null,
       onCleared = null,
       searchController = null,
       searchInitialText = null,
       searchAutofocus = false,
       searchFieldBorderColor = null,
       searchFieldBackgroundColor = null,
       icon = const Icon(Icons.arrow_back_ios, color: Colors.white);

  const THeader.search({
    super.key,
    this.backgroundColor,
    this.hintText,
    this.onSubmitted,
    this.onChanged,
    this.prefixAction,
    this.iconColor,
    this.bottomColor,
    this.onCleared,
    this.searchController,
    this.searchInitialText,
    this.searchAutofocus = false,
    this.searchFieldBorderColor,
    this.searchFieldBackgroundColor,
  }) : headerType = HeaderType.search,
       title = '',
       titleStyle = null,
       subtitle = null,
       subtitleStyle = null,
       suffixAction = null,
       enableCenterTitle = false,
       isBackButtonEnabled = true,
       leadingAvatar = null,
       icon = const Icon(Icons.arrow_back_ios, color: Colors.white);

  const THeader.brand({
    super.key,
    required this.icon,
    this.suffixAction,
    this.backgroundColor,
    this.bottomColor,
  }) : headerType = HeaderType.brand,
       title = '',
       titleStyle = null,
       isBackButtonEnabled = false,
       leadingAvatar = null,
       subtitle = null,
       subtitleStyle = null,
       prefixAction = null,
       enableCenterTitle = false,
       iconColor = null,
       hintText = null,
       onChanged = null,
       onSubmitted = null,
       onCleared = null,
       searchController = null,
       searchInitialText = null,
       searchAutofocus = false,
       searchFieldBorderColor = null,
       searchFieldBackgroundColor = null;

  @override
  State<THeader> createState() => _THeaderState();

  @override
  Size get preferredSize => const Size.fromHeight(56);
}

class _THeaderState extends State<THeader> {
  late TextEditingController _controller;
  bool _ownsController = false;
  bool _isTextNotEmpty = false;

  @override
  void initState() {
    super.initState();
    _controller =
        widget.searchController ??
        TextEditingController(text: widget.searchInitialText);
    _ownsController = widget.searchController == null;
    _isTextNotEmpty = _controller.text.isNotEmpty;
    _controller.addListener(_handleControllerChanged);
  }

  void _handleControllerChanged() {
    final isTextNotEmpty = _controller.text.isNotEmpty;
    if (isTextNotEmpty == _isTextNotEmpty) return;
    setState(() {
      _isTextNotEmpty = isTextNotEmpty;
    });
  }

  @override
  void didUpdateWidget(covariant THeader oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.searchController == oldWidget.searchController) return;

    _controller.removeListener(_handleControllerChanged);
    if (_ownsController) _controller.dispose();

    _controller =
        widget.searchController ??
        TextEditingController(text: widget.searchInitialText);
    _ownsController = widget.searchController == null;
    _isTextNotEmpty = _controller.text.isNotEmpty;
    _controller.addListener(_handleControllerChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_handleControllerChanged);
    if (_ownsController) _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.watch<TThemeManager>().state;
    return AppBar(
      toolbarHeight: 88.0,
      automaticallyImplyLeading: false,
      backgroundColor: widget.backgroundColor ?? theme.background,
      surfaceTintColor: Colors.transparent,
      titleSpacing: 0,
      centerTitle: widget.enableCenterTitle,
      iconTheme: IconThemeData(color: theme.foreground),
      elevation: 1,
      leading: widget.isBackButtonEnabled
          ? (widget.prefixAction ??
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 16.0, right: 8.0),
                    child: SvgPicture.asset(
                      Assets.svg.chevronLeft,
                      colorFilter: ColorFilter.mode(
                        widget.iconColor ?? theme.foreground,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ))
          : null,
      title: _buildHeaderContent(theme),
      actions: widget.suffixAction,
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(
          width: double.infinity,
          color: widget.bottomColor ?? theme.accent,
          height: 1.0,
        ),
      ),
    );
  }

  Widget _buildHeaderContent(TTheme theme) {
    switch (widget.headerType) {
      case HeaderType.defaultType:
      case HeaderType.nested:
        return _buildDefaultOrNestedHeader(theme);
      case HeaderType.homepage:
        return _buildHomepageHeader(theme);
      case HeaderType.search:
        return _buildSearchHeader(theme);
      case HeaderType.brand:
        return _buildBrandHeader();
    }
  }

  Widget _buildDefaultOrNestedHeader(TTheme theme) {
    final title = Text(
      widget.title,
      style: widget.titleStyle ?? TFontRegular.title3(context),
      textAlign: TextAlign.center,
    );
    final subtitle = widget.subtitle;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: subtitle == null
          ? title
          : Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                title,
                Text(
                  subtitle,
                  style:
                      widget.subtitleStyle ??
                      TFontRegular.caption2(context)
                          .copyWith(color: theme.mutedForeground),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
    );
  }

  Widget _buildHomepageHeader(TTheme theme) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          if (widget.prefixAction != null) ...[
            widget.prefixAction!,
            const SizedBox(width: 14),
          ],
          if (widget.leadingAvatar != null) ...[
            widget.leadingAvatar!,
            const SizedBox(width: 12),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style:
                      widget.titleStyle ??
                      TFontRegular.title3(context)
                          .copyWith(color: theme.foreground),
                  textAlign: TextAlign.center,
                ),
                if (widget.subtitle != null)
                  Text(
                    widget.subtitle!,
                    style:
                        widget.subtitleStyle ??
                        TFontRegular.caption2(context)
                            .copyWith(color: theme.mutedForeground),
                    textAlign: TextAlign.center,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchHeader(TTheme theme) {
    final isDarkMode = theme == context.read<TThemeManager>().darkTheme;
    final hasBorder = widget.searchFieldBorderColor != null;
    final fieldBackgroundColor =
        widget.searchFieldBackgroundColor ??
        (hasBorder ? theme.background : theme.accent);
    return Padding(
      padding: EdgeInsets.only(left: 8.0, right: 16.0),
      child: Row(
        children: [
          Flexible(
            child: Container(
              key: const ValueKey('theader-search-field'),
              padding: const EdgeInsets.only(left: 12.0),
              decoration: BoxDecoration(
                color: fieldBackgroundColor,
                borderRadius: BorderRadius.circular(8.0),
                border: hasBorder
                    ? Border.all(color: widget.searchFieldBorderColor!)
                    : null,
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    Assets.svg.magnifyingGlass,
                    colorFilter: ColorFilter.mode(
                      isDarkMode ? Colors.white : Colors.black,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 8.0),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      autofocus: widget.searchAutofocus,
                      decoration: InputDecoration(
                        hintText: widget.hintText,
                        hintStyle: TFontRegular.caption1(context)
                            .copyWith(color: theme.mutedForeground),
                        border: InputBorder.none,
                      ),
                      onChanged: (value) {
                        widget.onChanged?.call(value);
                      },
                      onSubmitted: (value) {
                        widget.onSubmitted?.call(value);
                      },
                    ),
                  ),
                  if (_isTextNotEmpty)
                    IconButton(
                      icon: SvgPicture.asset(
                        Assets.svg.xMark,
                        colorFilter: ColorFilter.mode(
                          isDarkMode ? Colors.white : Colors.black,
                          BlendMode.srcIn,
                        ),
                      ),
                      onPressed: () {
                        _controller.clear();
                        widget.onChanged?.call('');
                        widget.onCleared?.call();
                      },
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBrandHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: widget.icon,
    );
  }
}
