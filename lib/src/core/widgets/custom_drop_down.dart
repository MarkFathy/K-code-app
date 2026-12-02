import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/res/app_sizes.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/images_extension.dart';
import 'package:k_code/src/core/models/drop_down_model.dart';

import 'package:k_code/src/config/res/assets.gen.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    required this.list,
    required this.onChanged,
    this.hint,
    this.label,
    this.padding,
    this.isRequired = false,
    this.value,
    this.prefixIcon,
    this.icon,
    this.fillColor,
    this.borderColor,
  });

  final List<DropDownModel> list;
  final String? hint;
  final ValueChanged<DropDownModel?> onChanged;
  final String? label;
  final EdgeInsets? padding;
  final bool isRequired;
  final DropDownModel? value;
  final Widget? prefixIcon;
  final Widget? icon;
  final Color? fillColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<DropDownModel?> selectValue = ValueNotifier(value);
    return ValueListenableBuilder<DropDownModel?>(
      valueListenable: selectValue,
      builder: (context, value, child) {
        return Padding(
          padding: padding ?? EdgeInsets.symmetric(vertical: AppPadding.pH10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (label != null) ...[
                Row(
                  children: [
                    Text(label!, style: getTextStyle().whiteColor.s12.w400),
                    if (isRequired)
                      Text('*', style: getTextStyle().errorTextColor.s12.w400),
                  ],
                ),
                SizedBox(height: AppSize.sH8),
              ],
              Container(
                width: double.infinity,
                height: 65.h,
                padding: EdgeInsets.symmetric(
                  horizontal: AppPadding.pH16,
                  // vertical: 5.0,
                ),
                decoration: BoxDecoration(
                  color: fillColor ?? AppColors.surfaceField,
                  border: Border.all(
                    color: borderColor ?? AppColors.borderColor,
                    width: 1.sp,
                  ),
                  borderRadius: BorderRadius.circular(AppCircular.r16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    prefixIcon ?? const SizedBox(),
                    Expanded(
                      child: DropdownButton<DropDownModel>(
                        hint: hint != null
                            ? Text(
                                hint!,
                                style:
                                    getTextStyle().s14.w400.textSecondaryColor,
                              )
                            : null,
                        style: getTextStyle().s14.w400.textSecondaryColor,
                        value: value,
                        isExpanded: true,
                        underline: const SizedBox(),
                        icon:
                            icon ??
                            AppAssets.svg.dropDownArrow.toSVG(
                              color: AppColors.textSecondaryColor,
                            ),
                        items: list
                            .map(
                              (value) => DropdownMenuItem<DropDownModel>(
                                value: value,
                                child: Text(
                                  value.name,
                                  style: const TextStyle()
                                      .s14
                                      .w400
                                      .textPrimaryColor,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          selectValue.value = value;
                          onChanged.call(selectValue.value);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
