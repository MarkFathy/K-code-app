import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';

class ProfileLogoutTile extends StatelessWidget {
  final VoidCallback onConfirmLogout;

  const ProfileLogoutTile({super.key, required this.onConfirmLogout});

  void _showLogoutDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (bottomSheetContext) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 56.r,
                  height: 56.r,
                  decoration: BoxDecoration(
                    color: AppColors.errorTextColor.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.logout_rounded,
                    color: AppColors.errorTextColor,
                    size: 26.sp,
                  ),
                ),
                16.szH,
                Text(
                  LocaleKeys.profileLogoutConfirmTitle,
                  style: getTextStyle().s16.w700.textPrimaryColor,
                ),
                8.szH,
                Text(
                  LocaleKeys.profileLogoutConfirmDesc,
                  textAlign: TextAlign.center,
                  style: getTextStyle()
                      .s13
                      .w400
                      .textSecondaryColor
                      .copyWith(height: 1.5),
                ),
                24.szH,
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.borderColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 13.h),
                        ),
                        onPressed: () => Navigator.of(bottomSheetContext).pop(),
                        child: Text(
                          LocaleKeys.profileLogoutCancel,
                          style: getTextStyle().s13.w600.textSecondaryColor,
                        ),
                      ),
                    ),
                    12.szW,
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.errorTextColor,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          padding: EdgeInsets.symmetric(vertical: 13.h),
                        ),
                        onPressed: () {
                          Navigator.of(bottomSheetContext).pop();
                          onConfirmLogout();
                        },
                        child: Text(
                          LocaleKeys.profileLogout,
                          style: getTextStyle().s13.w600.whiteColor,
                        ),
                      ),
                    ),
                  ],
                ),
                8.szH,
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showLogoutDialog(context),
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: AppColors.errorTextColor.withValues(alpha: 0.2),
            width: 1.w,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: AppColors.errorTextColor.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.logout_rounded,
                color: AppColors.errorTextColor,
                size: 20.sp,
              ),
            ),
            14.szW,
            Expanded(
              child: Text(
                LocaleKeys.profileLogout,
                style: getTextStyle()
                    .s14
                    .w600
                    .copyWith(color: AppColors.errorTextColor),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14.sp,
              color: AppColors.errorTextColor.withValues(alpha: 0.6),
            ),
          ],
        ),
      ),
    );
  }
}
