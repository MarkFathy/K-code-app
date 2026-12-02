import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';
import 'package:k_code/features/profile/data/models/loyalty_profile_model.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';

class ProfileHeaderCard extends StatelessWidget {
  final UserEntity user;
  final LoyaltyProfileModel? loyaltyProfile;
  final VoidCallback onEditAvatar;
  final VoidCallback onEditProfile;

  const ProfileHeaderCard({
    super.key,
    required this.user,
    this.loyaltyProfile,
    required this.onEditAvatar,
    required this.onEditProfile,
  });

  @override
  Widget build(BuildContext context) {
    final hasAvatar = user.avatarUrl != null && user.avatarUrl!.isNotEmpty;
    final currentTier = loyaltyProfile?.currentLevel;
    final omrValue = loyaltyProfile?.omrValue ?? (user.points / 100.0);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.borderColor),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar with Camera Tap
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              GestureDetector(
                onTap: onEditAvatar,
                child: Container(
                  width: 54.r,
                  height: 54.r,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F2ED),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFDDD5CE),
                      width: 1.5.w,
                    ),
                  ),
                  child: ClipOval(
                    child: hasAvatar
                        ? CachedNetworkImage(
                            imageUrl: user.avatarUrl!,
                            fit: BoxFit.cover,
                            placeholder: (_, __) => Container(
                              color: AppColors.surfaceColor,
                              child: const Center(
                                child: SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.berryColor,
                                  ),
                                ),
                              ),
                            ),
                            errorWidget: (_, __, ___) => _buildInitials(),
                          )
                        : _buildInitials(),
                  ),
                ),
              ),
              GestureDetector(
                onTap: onEditAvatar,
                child: Container(
                  padding: EdgeInsets.all(4.w),
                  decoration: BoxDecoration(
                    color: AppColors.berryColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.whiteColor, width: 1.5.w),
                  ),
                  child: Icon(
                    Icons.camera_alt_rounded,
                    size: 10.sp,
                    color: AppColors.whiteColor,
                  ),
                ),
              ),
            ],
          ),
          12.szW,

          // Name, Email, and Points Badge
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        user.name.isNotEmpty ? user.name : 'عضوة KCODE',
                        style: getTextStyle().s14.w700.textPrimaryColor,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (user.isVerified) ...[
                      4.szW,
                      Icon(
                        Icons.verified_rounded,
                        color: AppColors.berryColor,
                        size: 14.sp,
                      ),
                    ],
                  ],
                ),
                2.szH,
                Text(
                  user.email,
                  style: getTextStyle().s11.w400.textSecondaryColor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                6.szH,
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F2ED),
                    borderRadius: BorderRadius.circular(6.r),
                    border: Border.all(color: const Color(0xFFECE7E3)),
                  ),
                  child: Text(
                    '${currentTier?.icon ?? "🌱"} ${user.points} نقطة كود (${omrValue.toStringAsFixed(3)} ر.ع.)',
                    style: getTextStyle().s10.w600.textPrimaryColor,
                  ),
                ),
              ],
            ),
          ),

          // Edit Button
          TextButton(
            onPressed: onEditProfile,
            style: TextButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'تعديل',
              style: getTextStyle().s12.w600.berryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInitials() {
    final initial = user.name.isNotEmpty ? user.name[0].toUpperCase() : 'K';
    return Container(
      color: const Color(0xFFF5F2ED),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: TextStyle(
          fontSize: 22.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.berryColor,
        ),
      ),
    );
  }
}
