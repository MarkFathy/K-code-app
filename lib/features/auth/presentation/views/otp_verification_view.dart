import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_state.dart';
import 'package:k_code/features/auth/presentation/widgets/auth_header_widget.dart';
import 'package:k_code/features/main_nav/presentation/views/main_nav_view.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';
import 'package:k_code/src/core/widgets/buttons/loading_button.dart';
import 'package:k_code/src/core/widgets/custom_messages.dart';
import 'package:k_code/src/core/widgets/resend_code.dart';
import 'package:k_code/src/core/widgets/text_fields/pin_text_field.dart';

class OtpVerificationView extends StatefulWidget {
  final String email;

  const OtpVerificationView({
    super.key,
    required this.email,
  });

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView> {
  late final TextEditingController _pinController;
  String _code = '';

  @override
  void initState() {
    super.initState();
    _pinController = TextEditingController();
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  Future<void> _onVerify(BuildContext context) async {
    if (_code.length < 6) return;
    await context.read<AuthCubit>().verifyOtp(
          email: widget.email,
          code: _code,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: ConstantManager.serviceLocator.get<AuthCubit>(),
      child: BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
          MessageUtils.showSnackBar(
            state.errorMessage!,
            textColor: AppColors.whiteColor,
            backgroundColor: AppColors.errorTextColor,
          );
        } else if (state.status == AuthStatus.authenticated) {
          MessageUtils.showSnackBar(
            LocaleKeys.loginSuccess,
            textColor: AppColors.whiteColor,
            backgroundColor: AppColors.berryColor,
          );
          Go.offAll(const MainNavView());
        } else if (state.successMessage != null &&
            state.successMessage!.isNotEmpty) {
          MessageUtils.showSimpleToast(msg: state.successMessage!);
        }
      },
      builder: (context, state) {
        return AppScaffold(
          backgroundColor: AppColors.canvasColor,
          safeTop: true,
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    color: AppColors.primaryColor,
                    onPressed: () => Go.back(),
                  ),
                ),
                10.szH,
                Container(
                  width: double.infinity,
                  padding:
                      EdgeInsets.symmetric(horizontal: 18.w, vertical: 24.h),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(18.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primaryColor.withValues(alpha: 0.06),
                        blurRadius: 20,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const AuthHeaderWidget(),
                      18.szH,
                      Text(
                        LocaleKeys.otpVerificationTitle,
                        textAlign: TextAlign.center,
                        style: getTextStyle().s20.w600.textPrimaryColor,
                      ),
                      8.szH,
                      Text(
                        '${LocaleKeys.otpVerificationSubtitle}\n${widget.email}',
                        textAlign: TextAlign.center,
                        style: getTextStyle().s12.w400.textSecondaryColor,
                      ),
                      28.szH,
                      CustomPinTextField(
                        controller: _pinController,
                        length: 6,
                        onChanged: (val) {
                          setState(() {
                            _code = val;
                          });
                        },
                        onCompleted: (val) {
                          _code = val;
                          _onVerify(context);
                        },
                      ),
                      24.szH,
                      LoadingButton(
                        title: LocaleKeys.otpVerifySubmit,
                        color: AppColors.berryColor,
                        onTap: _code.length == 6
                            ? () => _onVerify(context)
                            : null,
                      ),
                      20.szH,
                      ResendCode(
                        isOtpValid: state.status != AuthStatus.error,
                        errorMsg: state.errorMessage,
                        onResendCode: () {
                          context
                              .read<AuthCubit>()
                              .resendOtp(email: widget.email);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
      ),
    );
  }
}
