import 'package:example/gen/assets.gen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bamboo_ui_kit/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class ButtonScreen extends StatefulWidget {
  const ButtonScreen({super.key});

  @override
  State<ButtonScreen> createState() => _ButtonScreenState();
}

class _ButtonScreenState extends State<ButtonScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = context
        .read<TThemeManager>()
        .state;
    final isDarkMode = theme == context
        .read<TThemeManager>()
        .darkTheme;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: THeader.nested(
        title: 'Button',
        enableCenterTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TBreadcrumbs(
                items: [
                  TBreadcrumbItem(
                    onTap: () {},
                    icon: SvgPicture.asset(Assets.svg.home),
                  ),
                  TBreadcrumbItem(
                    onTap: () {},
                    label: 'Form',
                  ),
                  TBreadcrumbItem(
                    onTap: () {},
                    label: 'Button',
                  ),
                ],
              ),
              SizedBox(
                height: 12,
              ),
              TAccordion(
                title: 'Button General',
                titleStyle: TFontBold.headline(context),
                showDivider: false,
                initiallyExpanded: true,
                trailing: SvgPicture.asset(
                  Assets.svg.chevronDown,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: HexColor(gray300),
                    ),
                  ),
                  child: Column(
                    spacing: 16,
                    children: [
                      SizedBox(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width,
                        height: 48,
                        child: TButtonPrimary(
                          text: "Button Primary",
                          onPressed: () {},
                          onLongPress: () {},
                          loading: false,
                          longPressDuration: Duration(seconds: 3),
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width,
                        height: 48,
                        child: TButtonSecondary(
                          text: "Button Secondary",
                          onPressed: () {},
                          onLongPress: () {},
                          longPressDuration: Duration(seconds: 3),
                        ),
                      ),
                      TButtonDestructive(
                        text: "Button Destructive",
                        onPressed: () {},
                        onLongPress: () {},
                        longPressDuration: Duration(seconds: 3),
                      ),
                      SizedBox(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width,
                        height: 48,
                        child: TButtonOutline(
                          text: "Button Outline",
                          onPressed: () {},
                          onLongPress: () {},
                          longPressDuration: Duration(seconds: 3),
                        ),
                      ),
                      TButtonGhost(
                        text: "Button Ghost",
                        textStyle: TFontBold.body(context)
                            .copyWith(color: HexColor(primary500)),
                        onPressed: () {},
                        onLongPress: () {},
                        longPressDuration: Duration(seconds: 3),
                      ),
                      TButtonDisable(
                        text: "Button Disable",
                        onPressed: null,
                      ),
                    ],
                  ),
                ),
              ),
              TAccordion(
                title: 'Button With Left Icon',
                titleStyle: TFontBold.headline(context),
                showDivider: false,
                initiallyExpanded: true,
                trailing: SvgPicture.asset(
                  Assets.svg.chevronDown,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: HexColor(gray300),
                    ),
                  ),
                  child: Column(
                    spacing: 16,
                    children: [
                      TButtonPrimary(
                        text: "Button Primary",
                        prefixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonSecondary(
                        text: "Button Secondary",
                        prefixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            isDarkMode ? Colors.white : Colors.black,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonDestructive(
                        text: "Button Destructive",
                        prefixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonOutline(
                        text: "Button Outline",
                        textStyle: TFontBold.body(context)
                            .copyWith(color: HexColor(primary500)),
                        prefixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor(primary500),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonGhost(
                        text: "Button Ghost",
                        textStyle: TFontBold.body(context)
                            .copyWith(color: HexColor(primary500)),
                        prefixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor(primary500),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonDisable(
                        text: "Button Disable",
                        prefixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor('#23272E'),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: null,
                      ),
                    ],
                  ),
                ),
              ),
              TAccordion(
                title: 'Button With Right Icon',
                titleStyle: TFontBold.headline(context),
                showDivider: false,
                initiallyExpanded: true,
                trailing: SvgPicture.asset(
                  Assets.svg.chevronDown,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: HexColor(gray300),
                    ),
                  ),
                  child: Column(
                    spacing: 16,
                    children: [
                      TButtonPrimary(
                        text: "Button Primary",
                        suffixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonSecondary(
                        text: "Button Secondary",
                        suffixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            isDarkMode ? Colors.white : Colors.black,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonDestructive(
                        text: "Button Destructive",
                        suffixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonOutline(
                        text: "Button Outline",
                        textStyle: TFontBold.body(context)
                            .copyWith(color: HexColor(primary500)),
                        suffixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor(primary500),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonGhost(
                        text: "Button Ghost",
                        textStyle: TFontBold.body(context)
                            .copyWith(color: HexColor(primary500)),
                        suffixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor(primary500),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonDisable(
                        text: "Button Disable",
                        suffixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor('#23272E'),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: null,
                      ),
                    ],
                  ),
                ),
              ),
              TAccordion(
                title: "Button Only Icon",
                showDivider: false,
                initiallyExpanded: true,
                trailing: SvgPicture.asset(
                  Assets.svg.chevronDown,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: HexColor(gray300),
                    ),
                  ),
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: Column(
                    spacing: 16,
                    children: [
                      TButtonPrimary.icon(
                        icon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonSecondary.icon(
                        icon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor(gray900),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonDestructive.icon(
                        icon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonOutline.icon(
                        icon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor(primary500),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonGhost.icon(
                        icon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor(primary500),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonDisable.icon(
                        icon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            HexColor('#23272E'),
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: null,
                      ),
                    ],
                  ),
                ),
              ),
              TAccordion(
                title: "Button with Button Spinner",
                showDivider: false,
                initiallyExpanded: true,
                trailing: SvgPicture.asset(
                  Assets.svg.chevronDown,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: HexColor(gray300),
                    ),
                  ),
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: Column(
                    spacing: 16,
                    children: [
                      SizedBox(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width,
                        height: 48,
                        child: TButtonPrimary(
                          loading: true,
                          text: "Button Primary",
                          prefixIcon: SvgPicture.asset(
                            Assets.svg.plus,
                            colorFilter: ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                          onPressed: () {},
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width,
                        height: 48,
                        child: TButtonPrimary(
                          loading: true,
                          text: "Button Primary (Right Loading)",
                          loadingPosition: TButtonLoadingPosition.trailing,
                          prefixIcon: SvgPicture.asset(
                            Assets.svg.plus,
                            colorFilter: ColorFilter.mode(
                              Colors.white,
                              BlendMode.srcIn,
                            ),
                          ),
                          onPressed: () {},
                        ),
                      )
                    ],
                  ),
                ),
              ),
              TAccordion(
                title: "Button Icon Spacing",
                titleStyle: TFontBold.headline(context),
                showDivider: false,
                initiallyExpanded: true,
                trailing: SvgPicture.asset(
                  Assets.svg.chevronDown,
                  colorFilter: ColorFilter.mode(
                    isDarkMode ? Colors.white : Colors.black,
                    BlendMode.srcIn,
                  ),
                ),
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: HexColor(gray300),
                    ),
                  ),
                  width: MediaQuery
                      .of(context)
                      .size
                      .width,
                  child: Column(
                    spacing: 16,
                    children: [
                      TButtonPrimary(
                        text: "Icon Spacing 4",
                        iconSpacing: 4,
                        prefixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonPrimary(
                        text: "Icon Spacing 16",
                        iconSpacing: 16,
                        prefixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonPrimary(
                        text: "Right Icon Spacing 16",
                        iconSpacing: 16,
                        suffixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonPrimary(
                        text: "Loading Spacing 16",
                        loading: true,
                        iconSpacing: 16,
                        loadingPosition: TButtonLoadingPosition.trailing,
                        onPressed: () {},
                      ),
                      TButtonPrimary(
                        text: "Space Between",
                        spaceBetween: true,
                        prefixIcon: SvgPicture.asset(
                          Assets.svg.plus,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        suffixIcon: SvgPicture.asset(
                          Assets.svg.chevronDown,
                          colorFilter: ColorFilter.mode(
                            Colors.white,
                            BlendMode.srcIn,
                          ),
                        ),
                        onPressed: () {},
                      ),
                      TButtonPrimary(
                        text: "Space Between Loading",
                        spaceBetween: true,
                        loading: true,
                        loadingPosition: TButtonLoadingPosition.trailing,
                        // prefixIcon: SvgPicture.asset(
                        //   Assets.svg.plus,
                        //   colorFilter: ColorFilter.mode(
                        //     Colors.white,
                        //     BlendMode.srcIn,
                        //   ),
                        // ),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
