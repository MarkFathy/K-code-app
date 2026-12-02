import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class NavItemWidget extends StatelessWidget {
  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final int badgeCount;

  const NavItemWidget({
    super.key,
    required this.icon,
    this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.badgeCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = AppColors.berryColor;
    final inactiveColor = AppColors.textSecondaryColor;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 6.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    isSelected ? (activeIcon ?? icon) : icon,
                    size: 22.sp,
                    color: isSelected ? activeColor : inactiveColor,
                  ),
                  if (badgeCount > 0)
                    PositionedDirectional(
                      top: -4.h,
                      end: -8.w,
                      child: Container(
                        padding: EdgeInsets.all(3.r),
                        constraints: BoxConstraints(
                          minWidth: 16.r,
                          minHeight: 16.r,
                        ),
                        decoration: const BoxDecoration(
                          color: AppColors.berryColor,
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            '$badgeCount',
                            style: getTextStyle()
                                .whiteColor
                                .s10
                                .w600,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              3.szH,
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: getTextStyle()
                    .s11
                    .copyWith(
                      color: isSelected ? activeColor : inactiveColor,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}
