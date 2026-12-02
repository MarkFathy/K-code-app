import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:k_code/src/config/res/app_sizes.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/context_extension.dart';
import 'package:k_code/src/core/extensions/images_extension.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import '../../config/res/assets.gen.dart';
import '../../config/res/color_manager.dart';
import '../navigation/navigator.dart';

class MessageUtils {
  static void showSnackBar(
    String message, {
    Color? backgroundColor,
    Color? textColor,
    BuildContext? context,
    bool? isError,
  }) {
    final ctx = context ?? Go.navigatorKey.currentContext;
    if (ctx == null) return;

    final determinedIsError = isError ??
        (backgroundColor == AppColors.errorTextColor ||
            backgroundColor == AppColors.errorBackgroundColor ||
            (textColor != null && textColor == AppColors.errorTextColor));

    final effectiveBg = backgroundColor ?? AppColors.primaryColor;
    final accentColor = determinedIsError
        ? const Color(0xFFF87171)
        : AppColors.berryColor;

    final messenger = ScaffoldMessenger.of(ctx);
    messenger.hideCurrentSnackBar();

    final snackBar = SnackBar(
      duration: const Duration(seconds: ConstantManager.snackbarDuration),
      behavior: SnackBarBehavior.floating,
      elevation: 6,
      backgroundColor: effectiveBg,
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14.r),
        side: BorderSide(
          color: determinedIsError
              ? const Color(0xFFDC2626).withValues(alpha: 0.35)
              : AppColors.berryColor.withValues(alpha: 0.35),
          width: 1.w,
        ),
      ),
      content: Row(
        children: [
          Container(
            width: 32.w,
            height: 32.w,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(
              determinedIsError
                  ? Icons.error_outline_rounded
                  : Icons.check_circle_outline_rounded,
              color: accentColor,
              size: 18.sp,
            ),
          ),
          12.szW,
          Expanded(
            child: Text(
              message,
              style: getTextStyle()
                  .s13
                  .w500
                  .whiteColor
                  .copyWith(height: 1.35),
            ),
          ),
        ],
      ),
    );

    messenger.showSnackBar(snackBar);
  }

  static void showSimpleToast({
    required String msg,
    Color? color,
    Color? textColor,
  }) {
    Fluttertoast.showToast(
      msg: msg,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: color ?? AppColors.primaryColor,
      textColor: textColor ?? AppColors.whiteColor,
      fontSize: FontSize.s14,
    );
  }

  static void showTopMessageByWidget(Widget widget) {
    showToastWidget(
      widget,
      context: Go.navigatorKey.currentContext,
      animation: StyledToastAnimation.slideFromTop,
      reverseAnimation: StyledToastAnimation.slideToTop,
      position: StyledToastPosition.top,
      duration: const Duration(seconds: 3),
      animDuration: const Duration(milliseconds: 600),
    );
  }

  static void showTopMessageSuccess(String msg, {Duration? duration}) {
    showToastWidget(
      Container(
        padding: EdgeInsets.symmetric(
          vertical: AppPadding.pH12,
          horizontal: AppPadding.pW16,
        ),
        decoration: BoxDecoration(
          color: AppColors.successBackgroundColor,
          borderRadius: BorderRadius.circular(AppCircular.r32),
        ),
        child: Directionality(
          textDirection: Go.navigatorKey.currentContext!.isEn
              ? ui.TextDirection.ltr
              : ui.TextDirection.rtl,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              AppAssets.svg.avaterGreenIcon.toSVG(),
              4.szW,
              Text(msg, style: getTextStyle().successTextColor.w600.s12),
            ],
          ),
        ),
      ),
      context: Go.navigatorKey.currentContext,
      animation: StyledToastAnimation.slideFromTop,
      reverseAnimation: StyledToastAnimation.slideToTop,
      position: StyledToastPosition.top,
      duration: duration ?? const Duration(seconds: 3),
      animDuration: const Duration(milliseconds: 600),
    );
  }

  static void showTopMessageError(String errorMsg, {Duration? duration}) {
    showToastWidget(
      Container(
        padding: EdgeInsets.symmetric(
          vertical: AppPadding.pH12,
          horizontal: AppPadding.pW16,
        ),
        decoration: BoxDecoration(
          color: AppColors.errorBackgroundColor,
          borderRadius: BorderRadius.circular(AppCircular.r32),
        ),
        child: Text(errorMsg, style: getTextStyle().errorTextColor.w600.s12),
      ),
      context: Go.navigatorKey.currentContext,
      animation: StyledToastAnimation.slideFromTop,
      reverseAnimation: StyledToastAnimation.slideToTop,
      position: StyledToastPosition.top,
      duration: duration ?? const Duration(seconds: 3),
      animDuration: const Duration(milliseconds: 600),
    );
  }
}
