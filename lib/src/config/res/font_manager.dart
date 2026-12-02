import 'package:flutter/material.dart';
import 'package:k_code/src/config/res/constants_manager.dart';

class FontManager {
  static const String appFontFamily = ConstantManager.fontFamily;
  static const String fontFamilyMontserratArabic = ConstantManager.fontFamily;
  static const String fontFamilyMontserrat = ConstantManager.fontFamily;
}

TextStyle getTextStyle() {
  return const TextStyle(fontFamily: FontManager.appFontFamily);
}
