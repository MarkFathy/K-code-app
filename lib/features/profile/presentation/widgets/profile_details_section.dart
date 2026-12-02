import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';

class ProfileDetailsSection extends StatelessWidget {
  final UserEntity user;

  const ProfileDetailsSection({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final skinType = user.skinType;
    final hasSkinTypeImage =
        skinType?.image != null && skinType!.image!.isNotEmpty;

    return Container(
      width: double.infinity,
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
      padding: EdgeInsets.all(14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'بيانات البشرة والحساب الشخصي',
            style: getTextStyle().s13.w700.textPrimaryColor,
          ),
          12.szH,

          // Skin Type Card with description and image
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F2ED),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: const Color(0xFFECE7E3)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (hasSkinTypeImage)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: CachedNetworkImage(
                      imageUrl: skinType.image!,
                      width: 44.r,
                      height: 44.r,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => _buildSkinIcon(),
                    ),
                  )
                else
                  _buildSkinIcon(),
                10.szW,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'نوع البشرة المعتمد',
                            style: getTextStyle().s10.w600.textSecondaryColor,
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 6.w, vertical: 2.h),
                            decoration: BoxDecoration(
                              color: AppColors.berryColor,
                              borderRadius: BorderRadius.circular(6.r),
                            ),
                            child: Text(
                              skinType?.name ?? 'غير محدد',
                              style: getTextStyle().s10.w700.whiteColor,
                            ),
                          ),
                        ],
                      ),
                      if (skinType?.description != null &&
                          skinType!.description!.isNotEmpty) ...[
                        4.szH,
                        Text(
                          skinType.description!,
                          style: getTextStyle().s11.w400.textPrimaryColor,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          12.szH,

          // Phone Number
          _DetailRow(
            icon: Icons.phone_outlined,
            label: 'رقم الهاتف',
            value: (user.phone != null && user.phone!.isNotEmpty)
                ? user.phone!
                : 'غير مسجل',
          ),
          Divider(color: AppColors.borderColor, height: 18.h),

          // Birth Date
          _DetailRow(
            icon: Icons.cake_outlined,
            label: 'تاريخ الميلاد',
            value: (user.birthDate != null && user.birthDate!.isNotEmpty)
                ? user.birthDate!
                : 'غير مسجل',
          ),
        ],
      ),
    );
  }

  Widget _buildSkinIcon() {
    return Container(
      width: 44.r,
      height: 44.r,
      decoration: BoxDecoration(
        color: AppColors.berryColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Icon(
        Icons.spa_rounded,
        color: AppColors.berryColor,
        size: 22.sp,
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16.sp, color: AppColors.berryColor),
        8.szW,
        Text(
          label,
          style: getTextStyle().s12.w400.textSecondaryColor,
        ),
        const Spacer(),
        Text(
          value,
          style: getTextStyle().s12.w600.textPrimaryColor,
        ),
      ],
    );
  }
}
