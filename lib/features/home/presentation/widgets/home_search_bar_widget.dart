import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomeSearchBarWidget extends StatelessWidget {
  final ValueChanged<String>? onChanged;

  const HomeSearchBarWidget({super.key, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.whiteColor,
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 14.h),
      child: Container(
        height: 44.h,
        decoration: BoxDecoration(
          color: AppColors.canvasColor.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: AppColors.borderColor.withValues(alpha: 0.8),
            width: 1.w,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          children: [
            Icon(
              Icons.search_rounded,
              size: 20.sp,
              color: AppColors.textSecondaryColor,
            ),
            10.szW,
            Expanded(
              child: TextField(
                onChanged: onChanged,
                style: getTextStyle().s13.textPrimaryColor,
                decoration: InputDecoration(
                  hintText: LocaleKeys.homeSearchPlaceholder,
                  hintStyle: getTextStyle().s12.w400.textSecondaryColor,
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension on num {
  SizedBox get szW => SizedBox(width: toDouble().w);
}
