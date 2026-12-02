import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/profile/data/models/loyalty_profile_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_tier_model.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';

class ProfilePointsCard extends StatelessWidget {
  final int points;
  final LoyaltyProfileModel? loyaltyProfile;
  final List<LoyaltyTierModel> loyaltyLevels;

  const ProfilePointsCard({
    super.key,
    required this.points,
    this.loyaltyProfile,
    this.loyaltyLevels = const [],
  });

  void _showAllTiersSheet(BuildContext context) {
    if (loyaltyLevels.isEmpty) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
          ),
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: AppColors.borderColor,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),
              16.szH,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'مستويات برنامج ولاء KCODE',
                    style: getTextStyle().s16.w700.textPrimaryColor,
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(ctx),
                    icon: Icon(Icons.close_rounded,
                        color: AppColors.textSecondaryColor, size: 20.sp),
                  ),
                ],
              ),
              8.szH,
              Text(
                'اجمعي المزيد من النقاط مع كل طلب لترقية مستواك والاستمتاع بمزايا حصرية.',
                style: getTextStyle().s12.w400.textSecondaryColor,
              ),
              16.szH,
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: loyaltyLevels.length,
                  separatorBuilder: (_, __) => 10.szH,
                  itemBuilder: (_, index) {
                    final tier = loyaltyLevels[index];
                    final isCurrent =
                        loyaltyProfile?.currentLevel?.id == tier.id;

                    return Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: isCurrent
                            ? AppColors.berryColor.withValues(alpha: 0.05)
                            : AppColors.surfaceColor,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: isCurrent
                              ? AppColors.berryColor
                              : AppColors.borderColor,
                          width: isCurrent ? 1.5.w : 1.w,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 38.r,
                            height: 38.r,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.whiteColor,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.borderColor),
                            ),
                            child: Text(
                              tier.icon,
                              style: TextStyle(fontSize: 18.sp),
                            ),
                          ),
                          12.szW,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      tier.name,
                                      style: getTextStyle()
                                          .s13
                                          .w700
                                          .textPrimaryColor,
                                    ),
                                    if (isCurrent) ...[
                                      8.szW,
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 6.w, vertical: 2.h),
                                        decoration: BoxDecoration(
                                          color: AppColors.berryColor,
                                          borderRadius:
                                              BorderRadius.circular(6.r),
                                        ),
                                        child: Text(
                                          'مستواك الحالي',
                                          style:
                                              getTextStyle().s10.w700.whiteColor,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                2.szH,
                                Text(
                                  tier.maxPoints != null
                                      ? 'من ${tier.minPoints} إلى ${tier.maxPoints} نقطة'
                                      : 'أكثر من ${tier.minPoints} نقطة',
                                  style: getTextStyle()
                                      .s10
                                      .w600
                                      .textSecondaryColor,
                                ),
                                4.szH,
                                Text(
                                  tier.policy.isNotEmpty
                                      ? tier.policy
                                      : tier.description,
                                  style: getTextStyle()
                                      .s11
                                      .w400
                                      .textSecondaryColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              14.szH,
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentTier = loyaltyProfile?.currentLevel;
    final nextTier = loyaltyProfile?.nextLevel;
    final progress = loyaltyProfile?.progress ?? 0.0;
    final pointsNeeded = loyaltyProfile?.pointsToNextLevel ?? 0;
    final omrValue = loyaltyProfile?.omrValue ?? (points / 100.0);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF2E1633), // KCODE Luxury Deep Berry
            Color(0xFF4C1D48),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF2E1633).withValues(alpha: 0.28),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Tier and Points
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44.r,
                    height: 44.r,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      currentTier?.icon ?? '⭐',
                      style: TextStyle(fontSize: 22.sp),
                    ),
                  ),
                  12.szW,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentTier?.name ?? 'عضو KCODE',
                        style: getTextStyle().s15.w700.whiteColor,
                      ),
                      2.szH,
                      Text(
                        '$points نقطة كود (${omrValue.toStringAsFixed(3)} ر.ع.)',
                        style: getTextStyle().s11.w400.whiteColor.copyWith(
                              color:
                                  AppColors.whiteColor.withValues(alpha: 0.85),
                            ),
                      ),
                    ],
                  ),
                ],
              ),
              if (loyaltyLevels.isNotEmpty)
                InkWell(
                  onTap: () => _showAllTiersSheet(context),
                  borderRadius: BorderRadius.circular(12.r),
                  child: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: AppColors.whiteColor.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'المزايا',
                          style: getTextStyle().s10.w600.whiteColor,
                        ),
                        2.szW,
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 9.sp,
                          color: AppColors.whiteColor,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),

          // Progress to Next Tier
          if (nextTier != null) ...[
            14.szH,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'المستوى التالي: ${nextTier.name} ${nextTier.icon}',
                  style: getTextStyle().s11.w600.whiteColor.copyWith(
                        color: AppColors.whiteColor.withValues(alpha: 0.9),
                      ),
                ),
                Text(
                  'متبقي $pointsNeeded نقطة',
                  style: getTextStyle().s10.w400.whiteColor.copyWith(
                        color: AppColors.whiteColor.withValues(alpha: 0.75),
                      ),
                ),
              ],
            ),
            6.szH,
            ClipRRect(
              borderRadius: BorderRadius.circular(6.r),
              child: LinearProgressIndicator(
                value: progress.clamp(0.0, 1.0),
                minHeight: 6.h,
                backgroundColor: AppColors.whiteColor.withValues(alpha: 0.2),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFFFFD700), // Gold accent
                ),
              ),
            ),
          ],

          // Policy Perk Info
          if (currentTier != null && currentTier.policy.isNotEmpty) ...[
            12.szH,
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
              decoration: BoxDecoration(
                color: AppColors.whiteColor.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Text(
                currentTier.policy,
                style: getTextStyle().s10.w400.whiteColor.copyWith(
                      color: AppColors.whiteColor.withValues(alpha: 0.9),
                    ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
