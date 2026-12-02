import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:k_code/src/config/res/app_sizes.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/core/extensions/material_color_extension.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import '../res/color_manager.dart';

class AppTheme {
  BuildContext context = Go.navigatorKey.currentContext!;
  static ThemeData get light {
    return ThemeData(
      fontFamily: FontManager.appFontFamily,
      textTheme: ThemeData.light().textTheme.apply(
        fontFamily: FontManager.appFontFamily,
      ),
      primarySwatch: AppColors.primaryColor.toMaterialColor(),
      primaryColor: AppColors.primaryColor,
      splashColor: Colors.transparent,
      useMaterial3: true,
      highlightColor: AppColors.transparentColor,
      bottomSheetTheme: BottomSheetThemeData(
        modalBackgroundColor: AppColors.whiteColor,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(AppCircular.r32),
            topRight: Radius.circular(AppCircular.r32),
          ),
        ),
      ),
      scaffoldBackgroundColor: AppColors.scaffoldBackground,
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.primaryColor,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: AppColors.surfaceDisabledColor,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.pW4),
          foregroundColor: AppColors.primaryColor,
          minimumSize: Size(AppSize.sW30, AppSize.sH30),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.sH0),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(surfaceTintColor: Colors.transparent),
      appBarTheme: const AppBarTheme(
        foregroundColor: AppColors.primaryColor,
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
      ),
      iconTheme: IconThemeData(color: AppColors.primaryColor),
      inputDecorationTheme: const InputDecorationTheme(
        prefixIconColor: AppColors.surfaceDisabledColor,
      ),
    );
  }
}
