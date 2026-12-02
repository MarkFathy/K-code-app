import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/res/color_manager.dart';

class OnboardingIndicatorsWidget extends StatelessWidget {
  final int count;
  final int currentIndex;

  const OnboardingIndicatorsWidget({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          margin: EdgeInsets.symmetric(horizontal: 4.w),
          height: 6.h,
          width: isActive ? 26.w : 6.w,
          decoration: BoxDecoration(
            color: isActive ? AppColors.berryColor : AppColors.borderColor,
            borderRadius: BorderRadius.circular(10.r),
          ),
        );
      }),
    );
  }
}
