import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_ui_cubit.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_ui_state.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/widgets/buttons/loading_button.dart';
import 'package:k_code/src/core/widgets/custom_messages.dart';
import 'package:k_code/src/core/widgets/text_fields/default_text_field.dart';

class AuthLoginFormWidget extends StatefulWidget {
  const AuthLoginFormWidget({super.key});

  @override
  State<AuthLoginFormWidget> createState() => _AuthLoginFormWidgetState();
}

class _AuthLoginFormWidgetState extends State<AuthLoginFormWidget> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onLoginPressed() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || !email.contains('@')) {
      MessageUtils.showSnackBar(
        LocaleKeys.emailValidationMsg,
        textColor: AppColors.whiteColor,
        backgroundColor: AppColors.errorTextColor,
      );
      return;
    }
    if (password.isEmpty) {
      MessageUtils.showSnackBar(
        LocaleKeys.passwordValidationMsg,
        textColor: AppColors.whiteColor,
        backgroundColor: AppColors.errorTextColor,
      );
      return;
    }

    await context.read<AuthCubit>().login(
          email: email,
          password: password,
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
            DefaultTextField(
              controller: _passwordController,
              label: LocaleKeys.authPasswordLabel,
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
            10.szH,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () =>
                      context.read<AuthUiCubit>().toggleRememberMe(null),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 18.w,
                        height: 18.w,
                        decoration: BoxDecoration(
                          color: state.rememberMe
                              ? AppColors.berryColor
                              : AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(4.r),
                          border: Border.all(
                            color: state.rememberMe
                                ? AppColors.berryColor
                                : AppColors.borderColor,
                            width: 1.5.w,
                          ),
                        ),
                        child: state.rememberMe
                            ? Icon(
                                Icons.check_rounded,
                                size: 13.sp,
                                color: AppColors.whiteColor,
                              )
                            : null,
                      ),
                      8.szW,
                      Text(
                        LocaleKeys.authRememberMe,
                        style: getTextStyle().s12.w500.textSecondaryColor,
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    LocaleKeys.authForgotPassword,
                    style: getTextStyle().s12.w600.berryColor,
                  ),
                ),
              ],
            ),
            18.szH,
            Text(
              LocaleKeys.authVerificationNote,
              textAlign: TextAlign.center,
              style: getTextStyle().s11.w400.textSecondaryColor,
            ),
            LoadingButton(
              title: LocaleKeys.authSignIn,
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
              onTap: _onLoginPressed,
            ),
          ],
        );
      },
    );
  }
}
