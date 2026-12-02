import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/app_sizes.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import '../../../config/res/color_manager.dart';
import '../../helpers/validators.dart';

class DefaultTextField extends StatefulWidget {
  final String? hint;
  final bool secure;
  final TextInputType inputType;
  final TextEditingController? controller;
  final FormFieldValidator<String?>? validator;
  final String? label;
  final TextStyle? labelStyle;
  final bool? isOptional;
  final bool? isPhone;
  final Function(String?)? onSubmitted;
  final Color? fillColor;
  final Widget? prefixIcon;
  final bool readOnly;
  final bool filled;
  final int? maxLength;
  final TextAlign? textAlign;
  final EdgeInsetsGeometry? contentPadding;
  final GestureTapCallback? onTap;
  final String? suffixText;
  final TextInputAction action;
  final bool autoFocus;
  final FocusNode? focusNode;
  final Widget? prefixWidget;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffixIcon;
  final bool? isPassword;
  final int? maxLines;
  final bool? hasBorderColor;
  final Color? borderColor;
  final void Function(String?)? onChanged;
  final bool closeWhenTapOutSide;
  final TextStyle? style;
  final TextStyle? hintStyle;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final AutovalidateMode? autoValidateMode;
  final ValueNotifier<bool?>? validityNotifier;
  final BoxConstraints? prefixIconConstraints;

  const DefaultTextField({
    super.key,
    this.hint,
    this.secure = false,
    this.inputType = TextInputType.text,
    this.borderColor,
    this.onTap,
    this.controller,
    this.contentPadding,
    this.closeWhenTapOutSide = true,
    this.hasBorderColor = true,
    this.validator,
    this.label,
    this.labelStyle,
    this.isOptional = false,
    this.isPhone = false,
    this.onSubmitted,
    this.isPassword = false,
    this.fillColor,
    this.inputFormatters,
    this.prefixIcon,
    this.prefixWidget,
    this.maxLength,
    this.filled = true,
    this.readOnly = false,
    this.textAlign = TextAlign.start,
    this.action = TextInputAction.next,
    this.focusNode,
    this.autoFocus = false,
    this.suffixText,
    this.suffixIcon,
    this.maxLines,
    this.onChanged,
    this.style,
    this.padding,
    this.borderRadius,
    this.autoValidateMode,
    this.hintStyle,
    this.validityNotifier,
    this.prefixIconConstraints,
  });

  @override
  State<DefaultTextField> createState() => _DefaultTextFieldState();
}

class _DefaultTextFieldState extends State<DefaultTextField> {
  late bool _isSecure;

  @override
  void initState() {
    if (widget.isPassword != null) {
      _isSecure = true;
    }
    super.initState();
  }

  bool _isValid = true;

  bool get isValid => _isValid;

  void _validateInput(String value) {
    if (widget.validityNotifier == null) {
      return;
    }
    if (value.isEmpty) {
      setState(() => _isValid = true);
      widget.validityNotifier!.value = false;
      return;
    }

    final bool currentlyValid =
        Validators.validatePhone(widget.controller!.text) == null;

    if (_isValid != currentlyValid) {
      setState(() {
        _isValid = currentlyValid;
        widget.validityNotifier!.value = currentlyValid;
      });
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding ?? EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.label != null) ...[
            Row(
              children: [
                Text(
                  widget.label!,
                  style:
                      widget.labelStyle ?? getTextStyle().whiteColor.s14.w400,
                ),
                SizedBox(width: AppSize.sW16),
                if (widget.isOptional!)
                  Text(
                    "(${LocaleKeys.optional})",
                    style: getTextStyle().textSecondaryColor.s12.w400,
                    // style: TextStyleManager.redS12W400Style,
                  ),
              ],
            ),
            SizedBox(height: AppSize.sH8),
          ],
          TextFormField(
            autovalidateMode:
                widget.autoValidateMode ?? AutovalidateMode.onUserInteraction,
            controller: widget.controller,
            onChanged: widget.onChanged ?? _validateInput,
            inputFormatters: widget.inputFormatters,
            obscureText: widget.isPassword == true ? _isSecure : widget.secure,
            onTap: widget.onTap,

            onTapOutside: (event) {
              if (widget.closeWhenTapOutSide == true) {
                FocusScope.of(context).unfocus();
              }
            },
            keyboardType: widget.isPhone == true
                ? TextInputType.phone
                : widget.inputType,
            autofillHints: _getAutoFillHints(widget.inputType),
            validator: widget.validator,
            maxLength: widget.maxLength,
            readOnly: widget.onTap != null ? true : widget.readOnly,
            textAlign: widget.textAlign!,
            maxLines: widget.inputType == TextInputType.multiline
                ? widget.maxLines ?? 7
                : 1,
            style: widget.style ?? getTextStyle().s14.textPrimaryColor,
            onFieldSubmitted: widget.onSubmitted,
            textInputAction: widget.action,
            enableSuggestions: false,
            autocorrect: false,
            autofocus: widget.autoFocus,
            focusNode: widget.autoFocus == true ? widget.focusNode : null,
            cursorColor: AppColors.primaryColor,
            decoration: InputDecoration(
              isDense: true,
              contentPadding:
                  widget.contentPadding ??
                  EdgeInsetsDirectional.only(
                    top: AppPadding.pH24,
                    bottom: AppPadding.pH24,
                    start: AppPadding.pH12,
                  ),
              counterText: ConstantManager.emptyText,
              filled: widget.filled,
              suffixText: widget.suffixText,
              prefixIconConstraints: widget.prefixIconConstraints,
              prefixIcon: widget.prefixIcon,
              suffixIcon: widget.isPassword == true
                  ? IconButton(
                      onPressed: () {
                        setState(() {
                          _isSecure = !_isSecure;
                        });
                      },
                      icon: Icon(
                        _isSecure
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textPrimaryColor,
                      ),
                    )
                  : widget.isPhone == true
                  ? _suffixIconWhenPhoneType(context)
                  : widget.suffixIcon,
              prefix: widget.prefixWidget,
              fillColor: widget.fillColor ?? AppColors.surfaceField,
              hintText: widget.hint,
              hintStyle:
                  widget.hintStyle ??
                  getTextStyle().textSecondaryColor.s12.w400,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppCircular.r16),
                borderSide: BorderSide(
                  color: widget.borderColor ?? AppColors.borderColor,
                  width: 1.sp,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppCircular.r16),
                borderSide: BorderSide(
                  color: widget.borderColor ?? AppColors.borderColor,
                  width: 1.sp,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius:
                    widget.borderRadius ??
                    BorderRadius.circular(AppCircular.r16),
                borderSide: const BorderSide(color: AppColors.errorBorderColor),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius:
                    widget.borderRadius ??
                    BorderRadius.circular(AppCircular.r16),
                borderSide: const BorderSide(color: AppColors.errorBorderColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Widget _suffixIconWhenPhoneType(BuildContext context) {
  return SizedBox(
    width: AppSize.sW90,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('+966', style: getTextStyle().primaryColor.s14.w400),
        SizedBox(width: AppSize.sW8),
        // AppAssets.images.saudiFlag.path.toAsset(width: AppSize.sW25),
      ],
    ),
  );
}

List<String> _getAutoFillHints(TextInputType inputType) {
  if (inputType == TextInputType.emailAddress) {
    return [AutofillHints.email];
  } else if (inputType == TextInputType.datetime) {
    return [AutofillHints.birthday];
  } else if (inputType == TextInputType.phone) {
    return [AutofillHints.telephoneNumber];
  } else if (inputType == TextInputType.url) {
    return [AutofillHints.url];
  }
  return [AutofillHints.name, AutofillHints.username];
}
