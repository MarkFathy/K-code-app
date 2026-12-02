import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:k_code/features/auth/presentation/views/social_auth_view.dart';
import 'package:k_code/features/auth/presentation/widgets/google_logo_widget.dart';
import 'package:k_code/features/main_nav/presentation/views/main_nav_view.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/navigation/navigator.dart';

class AuthSocialFooterWidget extends StatelessWidget {
  final bool isLogin;

  const AuthSocialFooterWidget({super.key, required this.isLogin});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Divider(color: AppColors.borderColor, thickness: 1.h),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Text(
                LocaleKeys.authOrContinueWith,
                style: getTextStyle().s11.w400.textSecondaryColor,
              ),
            ),
            Expanded(
              child: Divider(color: AppColors.borderColor, thickness: 1.h),
            ),
          ],
        ),
        14.szH,
        InkWell(
          borderRadius: BorderRadius.circular(12.r),
          onTap: () {
            final authCubit = context.read<AuthCubit>();
            Go.to(
              SocialAuthView(
                provider: 'google',
                onAuthSuccess: (token, refreshToken) {
                  authCubit.loginWithToken(
                    token,
                    refreshToken: refreshToken,
                  );
                },
              ),
            );
          },
          child: Container(
            height: 48.h,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColors.borderColor, width: 1.w),
            ),
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const GoogleLogoWidget(),
                10.szW,
                Flexible(
                  child: Text(
                    isLogin
                        ? LocaleKeys.authContinueWithGoogle
                        : LocaleKeys.authRegisterWithGoogle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: getTextStyle().s13.w600.textPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
        18.szH,
        Divider(color: AppColors.borderColor, thickness: 1.h),
        14.szH,
        Text(
          LocaleKeys.authOrGuestSubtitle,
          textAlign: TextAlign.center,
          style: getTextStyle().s11.w400.textSecondaryColor,
        ),
        8.szH,
        InkWell(
          borderRadius: BorderRadius.circular(8.r),
          onTap: () => Go.offAll(const MainNavView()),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  LocaleKeys.authContinueAsGuest,
                  style: getTextStyle().s13.w600.berryColor,
                ),
                6.szW,
                Icon(
                  Directionality.of(context) == TextDirection.rtl
                      ? Icons.arrow_back_rounded
                      : Icons.arrow_forward_rounded,
                  size: 16.sp,
                  color: AppColors.berryColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
