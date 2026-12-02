import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/onboarding/domain/entities/onboarding_item_entity.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';

class OnboardingSlideWidget extends StatelessWidget {
  final OnboardingItemEntity item;

  const OnboardingSlideWidget({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 140.w,
            height: 140.w,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryColor.withValues(alpha: 0.08),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
              border: Border.all(
                color: AppColors.berryColor.withValues(alpha: 0.15),
                width: 2.w,
              ),
            ),
            alignment: Alignment.center,
            child: Icon(
              item.icon,
              size: 64.sp,
              color: AppColors.berryColor,
            ),
          ),
          42.szH,
          Text(
            item.title,
            textAlign: TextAlign.center,
            style:
                getTextStyle().s22.w700.textPrimaryColor.copyWith(height: 1.35),
          ),
          16.szH,
          Text(
            item.description,
            textAlign: TextAlign.center,
            style:
                getTextStyle().s14.w400.textSecondaryColor.copyWith(height: 1.6),
          ),
        ],
      ),
    );
  }
}
