import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';

class ProfileAvatarPickerSheet extends StatelessWidget {
  final void Function(File file) onImageSelected;

  const ProfileAvatarPickerSheet({super.key, required this.onImageSelected});

  static void show(BuildContext context, {required void Function(File file) onImageSelected}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => ProfileAvatarPickerSheet(onImageSelected: onImageSelected),
    );
  }

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    Navigator.of(context).pop();
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
      if (picked != null) {
        onImageSelected(File(picked.path));
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 44.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: AppColors.borderColor,
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
            ),
            16.szH,
            Text(
              LocaleKeys.profileChangePhoto,
              textAlign: TextAlign.center,
              style: getTextStyle().s16.w700.textPrimaryColor,
            ),
            20.szH,
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: AppColors.berryColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(Icons.camera_alt_outlined, color: AppColors.berryColor, size: 22.sp),
              ),
              title: Text(
                LocaleKeys.profileTakePhoto,
                style: getTextStyle().s14.w600.textPrimaryColor,
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textSecondaryColor),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              onTap: () => _pickImage(context, ImageSource.camera),
            ),
            8.szH,
            ListTile(
              leading: Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: AppColors.berryColor.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Icon(Icons.photo_library_outlined, color: AppColors.berryColor, size: 22.sp),
              ),
              title: Text(
                LocaleKeys.profileChooseFromGallery,
                style: getTextStyle().s14.w600.textPrimaryColor,
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textSecondaryColor),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
              onTap: () => _pickImage(context, ImageSource.gallery),
            ),
            12.szH,
          ],
        ),
      ),
    );
  }
}
