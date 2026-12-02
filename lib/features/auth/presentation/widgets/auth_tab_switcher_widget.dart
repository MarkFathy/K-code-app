import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_ui_state.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class AuthTabSwitcherWidget extends StatelessWidget {
  final AuthTab activeTab;
  final ValueChanged<AuthTab> onTabSelected;

  const AuthTabSwitcherWidget({
    super.key,
    required this.activeTab,
    required this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isLogin = activeTab == AuthTab.login;
    return Container(
      height: 44.h,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceWarmColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            alignment:
                isLogin ? AlignmentDirectional.centerStart : AlignmentDirectional.centerEnd,
            child: FractionallySizedBox(
              widthFactor: 0.5,
              heightFactor: 1,
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(8.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryColor.withValues(alpha: 0.06),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: _TabItemWidget(
                  title: LocaleKeys.authSignIn,
                  isSelected: isLogin,
                  onTap: () => onTabSelected(AuthTab.login),
                ),
              ),
              Expanded(
                child: _TabItemWidget(
                  title: LocaleKeys.authSignUp,
                  isSelected: !isLogin,
                  onTap: () => onTabSelected(AuthTab.register),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TabItemWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabItemWidget({
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: isSelected
              ? getTextStyle().s13.w600.textPrimaryColor
              : getTextStyle().s13.w500.textSecondaryColor,
          child: Text(title),
        ),
      ),
    );
  }
}

