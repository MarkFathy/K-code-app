import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/extensions/string_extension.dart';
import 'package:k_code/src/core/helpers/validators.dart';
import 'package:k_code/src/core/widgets/custom_widget_validator.dart';
import 'package:pinput/pinput.dart';
import '../../../config/res/color_manager.dart';

class CustomPinTextField extends StatefulWidget {
  final ValueChanged<String>? onCompleted;
  final TextEditingController controller;
  final String? label;
  final TextStyle? labelStyle;
  final bool? isRequired;
  final void Function(String)? onChanged;
  final bool isOtpValid;
  final int? length;

  const CustomPinTextField({
    super.key,
    required this.controller,
    this.onCompleted,
    this.label,
    this.labelStyle,
    this.isRequired = false,
    this.onChanged,
    this.isOtpValid = true,
    this.length,
  });

  @override
  State<CustomPinTextField> createState() => _CustomPinTextFieldState();
}

class _CustomPinTextFieldState extends State<CustomPinTextField> {
  @override
  Widget build(BuildContext context) {
    final pinLength = widget.length ?? ConstantManager.pinCodeFieldsCount;
    final pinWidth = pinLength > 4 ? 46.w : 75.w;
    final defaultPinTheme = PinTheme(
      width: pinWidth,
      height: 64.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: AppColors.surfaceField,
        shape: BoxShape.rectangle,
        border: Border.all(color: AppColors.borderColor),
      ),
      textStyle: getTextStyle().s16.w600.textPrimaryColor,
    );
    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.primaryColor, width: 2),
    );
    final submittedPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(
        color: widget.isOtpValid
            ? AppColors.borderColor
            : AppColors.errorBorderColor,
      ),
    );

    final errorPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: AppColors.errorBorderColor),
    );
    return CustomWidgetValidator(
      validator: Validators.validateEmpty,
      builder: (state) {
        return Directionality(
          textDirection: TextDirection.ltr,
          child: Pinput(
            length: pinLength,
            keyboardType: TextInputType.number,
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            forceErrorState: state.hasError,
            validator: (value) => Validators.validateEmpty(
              value,
              message: LocaleKeys.emptyOtpRequired,
            ),
            autofocus: true,
            onChanged: (value) =>
                widget.onChanged?.call(value.toEnglishNumbers()),
            separatorBuilder: (index) => (pinLength > 4 ? 6 : 8).szW,
            focusedPinTheme: focusedPinTheme,
            defaultPinTheme: defaultPinTheme,
            errorPinTheme: errorPinTheme,
            submittedPinTheme: submittedPinTheme,
            onCompleted: widget.onCompleted,
            controller: widget.controller,
            cursor: Container(
              height: 16.h,
              width: 2.w,
              color: AppColors.primaryColor,
            ),
          ),
        );
      },
    );
  }
}
