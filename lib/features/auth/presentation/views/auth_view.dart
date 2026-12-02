import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_state.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_ui_cubit.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_ui_state.dart';
import 'package:k_code/features/auth/presentation/views/otp_verification_view.dart';
import 'package:k_code/features/auth/presentation/widgets/auth_header_widget.dart';
import 'package:k_code/features/auth/presentation/widgets/auth_help_footer_widget.dart';
import 'package:k_code/features/auth/presentation/widgets/auth_login_form_widget.dart';
import 'package:k_code/features/auth/presentation/widgets/auth_register_form_widget.dart';
import 'package:k_code/features/auth/presentation/widgets/auth_social_footer_widget.dart';
import 'package:k_code/features/auth/presentation/widgets/auth_tab_switcher_widget.dart';
import 'package:k_code/features/main_nav/presentation/views/main_nav_view.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';
import 'package:k_code/src/core/widgets/custom_messages.dart';

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthUiCubit()),
        // Use BlocProvider.value so the lazySingleton AuthCubit is NOT disposed
        // when this route is replaced by MainNavView (Go.offAll).
        BlocProvider.value(
          value: ConstantManager.serviceLocator.get<AuthCubit>(),
        ),
      ],
      child: BlocListener<AuthCubit, AuthState>(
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
          } else if (state.status == AuthStatus.registeredNeedsOtp &&
              state.pendingEmail != null) {
            MessageUtils.showSimpleToast(
              msg: state.successMessage ?? LocaleKeys.registerSuccess,
            );
            Go.to(OtpVerificationView(email: state.pendingEmail!));
          }
        },
        child: AppScaffold(
          backgroundColor: AppColors.canvasColor,
          safeTop: true,
          body: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding:
                      EdgeInsets.symmetric(horizontal: 18.w, vertical: 20.h),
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
                  child: BlocBuilder<AuthUiCubit, AuthUiState>(
                    builder: (context, state) {
                      final isLogin = state.activeTab == AuthTab.login;
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const AuthHeaderWidget(),
                          18.szH,
                          Text(
                            LocaleKeys.authWelcomeTitle,
                            textAlign: TextAlign.center,
                            style: getTextStyle().s20.w600.textPrimaryColor,
                          ),
                          6.szH,
                          Text(
                            LocaleKeys.authWelcomeSubtitle,
                            textAlign: TextAlign.center,
                            style: getTextStyle().s12.w400.textSecondaryColor,
                          ),
                          18.szH,
                          AuthTabSwitcherWidget(
                            activeTab: state.activeTab,
                            onTabSelected: (tab) =>
                                context.read<AuthUiCubit>().selectTab(tab),
                          ),
                          20.szH,
                          AnimatedSize(
                            duration: const Duration(milliseconds: 260),
                            curve: Curves.easeOutCubic,
                            alignment: Alignment.topCenter,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 240),
                              switchInCurve: Curves.easeOutCubic,
                              switchOutCurve: Curves.easeInCubic,
                              child: isLogin
                                  ? const AuthLoginFormWidget(
                                      key: ValueKey('login_form'),
                                    )
                                  : const AuthRegisterFormWidget(
                                      key: ValueKey('register_form'),
                                    ),
                            ),
                          ),
                          AuthSocialFooterWidget(isLogin: isLogin),
                        ],
                      );
                    },
                  ),
                ),
                16.szH,
                const AuthHelpFooterWidget(),
                8.szH,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
