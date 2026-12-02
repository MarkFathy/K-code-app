import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/data/models/skin_type_model.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_state.dart';
import 'package:k_code/features/auth/presentation/views/auth_view.dart';
import 'package:k_code/features/profile/data/models/loyalty_profile_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_tier_model.dart';
import 'package:k_code/features/profile/presentation/widgets/profile_avatar_picker_sheet.dart';
import 'package:k_code/features/profile/presentation/widgets/profile_details_section.dart';
import 'package:k_code/features/profile/presentation/widgets/profile_edit_sheet.dart';
import 'package:k_code/features/profile/presentation/widgets/profile_header_card.dart';
import 'package:k_code/features/profile/presentation/widgets/profile_logout_tile.dart';
import 'package:k_code/features/profile/presentation/widgets/profile_points_card.dart';
import 'package:k_code/features/profile/presentation/widgets/profile_quick_actions_section.dart';
import 'package:k_code/features/profile/presentation/widgets/profile_quote_card.dart';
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

class ProfileTabView extends StatelessWidget {
  const ProfileTabView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: ConstantManager.serviceLocator.get<AuthCubit>()
        // Only call checkAuthStatus if not already authenticated to avoid
        // redundant API calls when navigating back to the profile tab.
        ..maybeCheckAuthStatus(),
      child: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
            MessageUtils.showSnackBar(
              state.errorMessage!,
              backgroundColor: AppColors.errorTextColor,
            );
          } else if (state.successMessage != null &&
              state.successMessage!.isNotEmpty) {
            MessageUtils.showSnackBar(
              state.successMessage!,
              backgroundColor: AppColors.berryColor,
            );
          }
        },
        builder: (context, state) {
          final user = state.user;
          final isAuthenticated = state.status == AuthStatus.authenticated;
          final isChecking = state.status == AuthStatus.initial ||
              (isAuthenticated && user == null && state.isLoadingProfile);

          return AppScaffold(
            backgroundColor: AppColors.canvasColor,
            body: SafeArea(
              child: RefreshIndicator(
                color: AppColors.berryColor,
                onRefresh: () async {
                  if (isAuthenticated) {
                    await context.read<AuthCubit>().loadFullProfile();
                  }
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            LocaleKeys.profileTitle,
                            style: getTextStyle().s20.w700.textPrimaryColor,
                          ),
                          if (isAuthenticated && user != null)
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 4.h),
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(14.r),
                                border:
                                    Border.all(color: AppColors.borderColor),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.shield_outlined,
                                    size: 13.sp,
                                    color: AppColors.berryColor,
                                  ),
                                  4.szW,
                                  Text(
                                    'KCODE ID #${user.id > 0 ? user.id : 'MEMBER'}',
                                    style: getTextStyle()
                                        .s10
                                        .w700
                                        .textSecondaryColor,
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      14.szH,
                      if (isChecking)
                        const _ProfileLoadingSkeleton()
                      else if (isAuthenticated)
                        _AuthenticatedProfileWidget(
                          user: user ??
                              const UserEntity(
                                id: 0,
                                name: 'عضوة KCODE',
                                email: '',
                              ),
                          loyaltyProfile: state.loyaltyProfile,
                          loyaltyLevels: state.loyaltyLevels,
                          skinTypes: state.skinTypes,
                        )
                      else
                        const _GuestProfileWidget(),
                      14.szH,
                      // Minimalist Footer
                      Text(
                        'KCODE • سلطنة عمان • الإصدار 2.4',
                        textAlign: TextAlign.center,
                        style: getTextStyle().s10.w400.copyWith(
                              color: const Color(0xFF8C8480),
                            ),
                      ),
                      16.szH,
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _AuthenticatedProfileWidget extends StatelessWidget {
  final UserEntity user;
  final LoyaltyProfileModel? loyaltyProfile;
  final List<LoyaltyTierModel> loyaltyLevels;
  final List<SkinTypeModel> skinTypes;

  const _AuthenticatedProfileWidget({
    required this.user,
    this.loyaltyProfile,
    this.loyaltyLevels = const [],
    this.skinTypes = const [],
  });

  void _handlePickAvatar(BuildContext context) {
    ProfileAvatarPickerSheet.show(
      context,
      onImageSelected: (File imageFile) async {
        final success =
            await context.read<AuthCubit>().updateAvatar(imageFile);
        if (success) {
          MessageUtils.showSnackBar(
            LocaleKeys.profilePhotoUpdated,
            backgroundColor: AppColors.berryColor,
          );
        }
      },
    );
  }

  void _handleEditProfile(BuildContext context) {
    ProfileEditSheet.show(
      context,
      user: user,
      skinTypes: skinTypes,
      onSave: ({
        required String name,
        required String phone,
        String? birthDate,
        String? quote,
        int? skinTypeId,
        String? currentPassword,
      }) async {
        final success = await context.read<AuthCubit>().updateProfile(
              name: name,
              phone: phone,
              birthDate: birthDate,
              quote: quote,
              skinTypeId: skinTypeId,
              currentPassword: currentPassword,
            );
        if (success) {
          MessageUtils.showSnackBar(
            LocaleKeys.profileSavedSuccessfully,
            backgroundColor: AppColors.berryColor,
          );
        }
        return success;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 1. Minimal User Header
        ProfileHeaderCard(
          user: user,
          loyaltyProfile: loyaltyProfile,
          onEditAvatar: () => _handlePickAvatar(context),
          onEditProfile: () => _handleEditProfile(context),
        ),
        12.szH,

        // 2. Personal Skincare Motto (Quote API)
        ProfileQuoteCard(quote: user.quote),
        12.szH,

        // 3. Loyalty Tier & VIP Points Card
        ProfilePointsCard(
          points: user.points,
          loyaltyProfile: loyaltyProfile,
          loyaltyLevels: loyaltyLevels,
        ),
        12.szH,

        // 4. Skin Type & Registered Details
        ProfileDetailsSection(user: user),
        12.szH,

        // 5. Grouped Quick Actions (KCODE Minimal List)
        const ProfileQuickActionsSection(),
        14.szH,

        // 6. Minimal Logout Action
        ProfileLogoutTile(
          onConfirmLogout: () async {
            await context.read<AuthCubit>().logout();
            Go.offAll(const AuthView());
          },
        ),
      ],
    );
  }
}

class _ProfileLoadingSkeleton extends StatelessWidget {
  const _ProfileLoadingSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        4,
        (i) => Container(
          margin: EdgeInsets.only(bottom: 12.h),
          height: i == 0 ? 90.h : (i == 1 ? 70.h : 110.h),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Center(
            child: SizedBox(
              width: 20.r,
              height: 20.r,
              child: const CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.berryColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GuestProfileWidget extends StatelessWidget {
  const _GuestProfileWidget();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 36.h),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.04),
            blurRadius: 18,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: AppColors.borderColor, width: 1.w),
      ),
      child: Column(
        children: [
          Container(
            width: 72.r,
            height: 72.r,
            decoration: BoxDecoration(
              color: AppColors.berryColor.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person_outline_rounded,
              size: 38.sp,
              color: AppColors.berryColor,
            ),
          ),
          20.szH,
          Text(
            LocaleKeys.authWelcomeTitle,
            textAlign: TextAlign.center,
            style: getTextStyle().s16.w700.textPrimaryColor,
          ),
          8.szH,
          Text(
            LocaleKeys.authWelcomeSubtitle,
            textAlign: TextAlign.center,
            style: getTextStyle()
                .s12
                .w400
                .textSecondaryColor
                .copyWith(height: 1.5),
          ),
          24.szH,
          LoadingButton(
            title: LocaleKeys.authSignIn,
            onTap: () async => Go.offAll(const AuthView()),
          ),
        ],
      ),
    );
  }
}
