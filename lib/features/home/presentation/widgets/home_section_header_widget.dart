import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomeSectionHeaderWidget extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onViewAll;

  const HomeSectionHeaderWidget({
    super.key,
    required this.title,
    this.subtitle,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: getTextStyle().s16.w700.textPrimaryColor,
                ),
                if (subtitle != null) ...[
                  4.szH,
                  Text(
                    subtitle!,
                    style: getTextStyle().s11.w400.textSecondaryColor,
                  ),
                ],
              ],
            ),
          ),
          if (onViewAll != null)
            GestureDetector(
              onTap: onViewAll,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 2.h),
                child: Text(
                  LocaleKeys.homeViewAll,
                  style: getTextStyle().s12.w600.berryColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}
