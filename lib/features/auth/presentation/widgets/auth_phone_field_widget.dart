import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/widgets/text_fields/default_text_field.dart';

class AuthPhoneFieldWidget extends StatelessWidget {
  final TextEditingController controller;
  final String countryCode;
  final ValueChanged<String> onCountryCodeChanged;

  const AuthPhoneFieldWidget({
    super.key,
    required this.controller,
    required this.countryCode,
    required this.onCountryCodeChanged,
  });

  static const List<String> _countryCodes = [
    '+968',
    '+971',
    '+966',
    '+965',
    '+974',
    '+973',
    '+20',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.authPhoneOptionalLabel,
          style: getTextStyle().s12.w600.textPrimaryColor,
        ),
        8.szH,
        Container(
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              color: AppColors.borderColor,
              width: 1.sp,
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
          child: Row(
            children: [
              PopupMenuButton<String>(
                initialValue: countryCode,
                onSelected: onCountryCodeChanged,
                color: AppColors.whiteColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                itemBuilder: (context) {
                  return _countryCodes
                      .map(
                        (code) => PopupMenuItem<String>(
                          value: code,
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text(
                              code,
                              style: getTextStyle().s13.w600.textPrimaryColor,
                            ),
                          ),
                        ),
                      )
                      .toList();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: AppColors.berryColor,
                      width: 1.2.w,
                    ),
                  ),
                  child: Directionality(
                    textDirection: TextDirection.ltr,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          countryCode,
                          style: getTextStyle().s12.w600.textPrimaryColor,
                        ),
                        4.szW,
                        Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 16.sp,
                          color: AppColors.textPrimaryColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              8.szW,
              Expanded(
                child: DefaultTextField(
                  controller: controller,
                  hint: LocaleKeys.authPhoneHint,
                  inputType: TextInputType.phone,
                  fillColor: Colors.transparent,
                  borderColor: Colors.transparent,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 4.w,
                    vertical: 12.h,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

