import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomeAnnouncementBarWidget extends StatelessWidget {
  final String? text;

  const HomeAnnouncementBarWidget({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 7.h, horizontal: 12.w),
      color: AppColors.primaryColor,
      child: Center(
        child: Text(
          (text != null && text!.isNotEmpty)
              ? text!
              : LocaleKeys.homeAnnouncement,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: getTextStyle()
              .whiteColor
              .s11
              .w500,
        ),
      ),
    );
  }
}
