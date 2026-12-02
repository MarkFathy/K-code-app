import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/assets.gen.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/images_extension.dart';

class HomeFooterWidget extends StatelessWidget {
  const HomeFooterWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.primaryColor,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 26.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ColorFiltered(
            colorFilter: const ColorFilter.mode(
              AppColors.whiteColor,
              BlendMode.srcIn,
            ),
            child: AppAssets.svg.logo.toSVG(height: 20.h),
          ),
          12.szH,
          Text(
            LocaleKeys.homeFooterAbout,
            textAlign: TextAlign.center,
            style: getTextStyle()
                .s11
                .w400
                .copyWith(color: AppColors.whiteColor.withValues(alpha: 0.8)),
          ),
          18.szH,
          Divider(
            color: AppColors.whiteColor.withValues(alpha: 0.15),
            thickness: 1.h,
          ),
          14.szH,
          Text(
            LocaleKeys.homeAllRightsReserved,
            textAlign: TextAlign.center,
            style: getTextStyle()
                .s10
                .w400
                .copyWith(color: AppColors.whiteColor.withValues(alpha: 0.6)),
          ),
        ],
      ),
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}
