import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'color_manager.dart';

extension TextStyleEx on TextStyle {
  TextStyle get w700 => copyWith(fontWeight: FontWeight.w700);
  TextStyle get w600 => copyWith(fontWeight: FontWeight.w600);
  TextStyle get w500 => copyWith(fontWeight: FontWeight.w500);
  TextStyle get w400 => copyWith(fontWeight: FontWeight.w400);
  TextStyle get w300 => copyWith(fontWeight: FontWeight.w300);

  TextStyle get s8 => copyWith(fontSize: 8.sp);
  TextStyle get s10 => copyWith(fontSize: 10.sp);
  TextStyle get s11 => copyWith(fontSize: 11.sp);
  TextStyle get s12 => copyWith(fontSize: 12.sp);
  TextStyle get s13 => copyWith(fontSize: 13.sp);
  TextStyle get s14 => copyWith(fontSize: 14.sp);
  TextStyle get s15 => copyWith(fontSize: 15.sp);
  TextStyle get s16 => copyWith(fontSize: 16.sp);
  TextStyle get s18 => copyWith(fontSize: 18.sp);
  TextStyle get s20 => copyWith(fontSize: 20.sp);
  TextStyle get s22 => copyWith(fontSize: 22.sp);
  TextStyle get s24 => copyWith(fontSize: 24.sp);
  TextStyle get s26 => copyWith(fontSize: 26.sp);
  TextStyle get s28 => copyWith(fontSize: 28.sp);
  TextStyle get s32 => copyWith(fontSize: 32.sp);
  TextStyle get s40 => copyWith(fontSize: 40.sp);
  TextStyle get s50 => copyWith(fontSize: 50.sp);

  TextStyle get underline => copyWith(decoration: TextDecoration.underline);
  TextStyle get lineThrough => copyWith(decoration: TextDecoration.lineThrough);
  TextStyle get overLine => copyWith(decoration: TextDecoration.overline);
  TextStyle get ellipsis => copyWith(overflow: TextOverflow.ellipsis);

  TextStyle get primaryColor => copyWith(color: AppColors.primaryColor);
  TextStyle get berryColor => copyWith(color: AppColors.berryColor);
  TextStyle get textPrimaryColor => copyWith(color: AppColors.textPrimaryColor);
  TextStyle get textSecondaryColor =>
      copyWith(color: AppColors.textSecondaryColor);
  TextStyle get textAccentColor => copyWith(color: AppColors.textAccentColor);
  TextStyle get errorTextColor => copyWith(color: AppColors.errorTextColor);
  TextStyle get borderSecondaryColor => copyWith(color: AppColors.borderColor);
  TextStyle get surfaceDisabledColor =>
      copyWith(color: AppColors.surfaceDisabledColor);
  TextStyle get alertColor => copyWith(color: AppColors.alertColor);
  TextStyle get whiteColor => copyWith(color: AppColors.whiteColor);
  TextStyle get scaffoldBackground =>
      copyWith(color: AppColors.scaffoldBackground);
  TextStyle get transparentColor => copyWith(color: AppColors.transparentColor);
  TextStyle get yellowDarkColor => copyWith(color: AppColors.yellowDarkColor);
  TextStyle get successTextColor => copyWith(color: AppColors.successTextColor);
}
