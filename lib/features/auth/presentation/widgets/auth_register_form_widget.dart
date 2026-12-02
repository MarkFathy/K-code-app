import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_ui_cubit.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_ui_state.dart';
import 'package:k_code/features/auth/presentation/widgets/auth_phone_field_widget.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/models/drop_down_model.dart';
import 'package:k_code/src/core/widgets/buttons/loading_button.dart';
import 'package:k_code/src/core/widgets/custom_drop_down.dart';
import 'package:k_code/src/core/widgets/custom_messages.dart';
import 'package:k_code/src/core/widgets/text_fields/default_text_field.dart';

class AuthRegisterFormWidget extends StatefulWidget {
  const AuthRegisterFormWidget({super.key});

  @override
  State<AuthRegisterFormWidget> createState() => _AuthRegisterFormWidgetState();
}

class _AuthRegisterFormWidgetState extends State<AuthRegisterFormWidget> {
  late final TextEditingController _fullNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  List<DropDownModel> _skinTypes() {
    return [
      DropDownModel(id: 1, name: LocaleKeys.skinTypeNormal),
      DropDownModel(id: 2, name: LocaleKeys.skinTypeDry),
      DropDownModel(id: 3, name: LocaleKeys.skinTypeOily),
      DropDownModel(id: 4, name: LocaleKeys.skinTypeCombination),
      DropDownModel(id: 5, name: LocaleKeys.skinTypeSensitive),
    ];
  }

  Future<void> _onRegisterPressed(AuthUiState state) async {
    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (fullName.length < 3) {
      MessageUtils.showSnackBar(
        LocaleKeys.nameValidationMsg,
        textColor: AppColors.whiteColor,
        backgroundColor: AppColors.errorTextColor,
      );
      return;
    }
    if (email.isEmpty || !email.contains('@')) {
      MessageUtils.showSnackBar(
        LocaleKeys.emailValidationMsg,
        textColor: AppColors.whiteColor,
        backgroundColor: AppColors.errorTextColor,
      );
      return;
    }
    if (phone.isEmpty) {
      MessageUtils.showSnackBar(
        LocaleKeys.phoneValidationMsg,
        textColor: AppColors.whiteColor,
        backgroundColor: AppColors.errorTextColor,
      );
      return;
    }

    final fullPhone =
        phone.startsWith('+') ? phone : '${state.countryCode}$phone';
    final passwordRegex = RegExp(r'^(?=.*[A-Z]).{6,}$');
    if (!passwordRegex.hasMatch(password)) {
      MessageUtils.showSnackBar(
        LocaleKeys.passwordValidationMsg,
        textColor: AppColors.whiteColor,
        backgroundColor: AppColors.errorTextColor,
      );
      return;
    }
    if (password != confirmPassword) {
      MessageUtils.showSnackBar(
        LocaleKeys.passwordsDoNotMatch,
        textColor: AppColors.whiteColor,
        backgroundColor: AppColors.errorTextColor,
      );
      return;
    }

    await context.read<AuthCubit>().register(
          name: fullName,
          email: email,
          password: password,
          passwordConfirmation: confirmPassword,
          phone: fullPhone,
          skinTypeId: state.selectedSkinType?.id,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthUiCubit, AuthUiState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DefaultTextField(
              controller: _fullNameController,
              label: LocaleKeys.authFullNameLabel,
              labelStyle: getTextStyle().s12.w600.textPrimaryColor,
              hint: LocaleKeys.authFullNameHint,
              fillColor: AppColors.whiteColor,
              borderColor: AppColors.borderColor,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 14.h,
              ),
            ),
            14.szH,
            DefaultTextField(
              controller: _emailController,
              label: LocaleKeys.authEmailLabel,
              labelStyle: getTextStyle().s12.w600.textPrimaryColor,
              hint: LocaleKeys.authEmailHint,
              inputType: TextInputType.emailAddress,
              fillColor: AppColors.whiteColor,
              borderColor: AppColors.borderColor,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 14.h,
              ),
            ),
            14.szH,
            AuthPhoneFieldWidget(
              controller: _phoneController,
              countryCode: state.countryCode,
              onCountryCodeChanged: (code) =>
                  context.read<AuthUiCubit>().selectCountryCode(code),
            ),
            14.szH,
            DefaultTextField(
              controller: _passwordController,
              label: LocaleKeys.authPasswordLabel,
              labelStyle: getTextStyle().s12.w600.textPrimaryColor,
              hint: LocaleKeys.authPasswordHint,
              isPassword: true,
              fillColor: AppColors.whiteColor,
              borderColor: AppColors.borderColor,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 14.h,
              ),
            ),
            14.szH,
            DefaultTextField(
              controller: _confirmPasswordController,
              label: LocaleKeys.authConfirmPasswordLabel,
              labelStyle: getTextStyle().s12.w600.textPrimaryColor,
              hint: LocaleKeys.authPasswordHint,
              isPassword: true,
              action: TextInputAction.done,
              fillColor: AppColors.whiteColor,
              borderColor: AppColors.borderColor,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 14.w,
                vertical: 14.h,
              ),
            ),
            14.szH,
            Text(
              LocaleKeys.authSkinTypeOptionalLabel,
              style: getTextStyle().s12.w600.textPrimaryColor,
            ),
            8.szH,
            CustomDropDown(
              list: _skinTypes(),
              value: state.selectedSkinType,
              hint: LocaleKeys.authSkinTypeHint,
              fillColor: AppColors.whiteColor,
              borderColor: AppColors.borderColor,
              padding: EdgeInsets.zero,
              icon: Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 20.sp,
                color: AppColors.textPrimaryColor,
              ),
              onChanged: (value) =>
                  context.read<AuthUiCubit>().selectSkinType(value),
            ),
            16.szH,
            Text(
              LocaleKeys.authVerificationNote,
              textAlign: TextAlign.center,
              style: getTextStyle().s11.w400.textSecondaryColor,
            ),
            LoadingButton(
              title: LocaleKeys.authSignUpSubmit,
              height: 50.h,
              borderRadius: 12.r,
              color: AppColors.primaryColor,
              margin: EdgeInsets.only(top: 10.h, bottom: 16.h),
              trailingIcon: Icon(
                Directionality.of(context) == TextDirection.rtl
                    ? Icons.arrow_back_rounded
                    : Icons.arrow_forward_rounded,
                size: 18.sp,
                color: AppColors.whiteColor,
              ),
              onTap: () => _onRegisterPressed(state),
            ),
          ],
        );
      },
    );
  }
}
