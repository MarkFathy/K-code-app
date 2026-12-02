import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:k_code/src/config/res/app_sizes.dart';
import 'package:k_code/src/config/res/color_manager.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? endDrawer;
  final Color? backgroundColor;
  final bool safeTop;
  final bool safeBottom;
  final SystemUiOverlayStyle? systemUiOverlayStyle;

  const AppScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.endDrawer,
    this.backgroundColor,
    this.safeTop = false,
    this.safeBottom = true,
    this.systemUiOverlayStyle,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: systemUiOverlayStyle ??
          const SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: Brightness.light,
            statusBarBrightness: Brightness.dark,
            systemNavigationBarColor: Colors.transparent,
            systemNavigationBarIconBrightness: Brightness.light,
          ),
      child: Scaffold(
        backgroundColor: backgroundColor ?? AppColors.whiteColor,
        appBar: appBar,
        endDrawer: endDrawer,
        floatingActionButton: floatingActionButton,
        body: SafeArea(top: safeTop, bottom: safeBottom, child: body),
        bottomNavigationBar: bottomNavigationBar != null
            ? SafeArea(
                top: safeTop,
                bottom: safeBottom,
                child: Padding(
                  padding: safeBottom
                      ? EdgeInsets.only(bottom: AppPadding.pH16)
                      : EdgeInsets.zero,
                  child: bottomNavigationBar!,
                ),
              )
            : null,
      ),
    );
  }
}
