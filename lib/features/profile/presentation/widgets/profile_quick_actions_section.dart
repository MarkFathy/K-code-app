import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/extensions/sized_box_helper.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/widgets/custom_messages.dart';

class ProfileQuickActionsSection extends StatefulWidget {
  final VoidCallback? onOrdersTap;
  final VoidCallback? onRoutineTap;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onAddressesTap;

  const ProfileQuickActionsSection({
    super.key,
    this.onOrdersTap,
    this.onRoutineTap,
    this.onWishlistTap,
    this.onAddressesTap,
  });

  @override
  State<ProfileQuickActionsSection> createState() =>
      _ProfileQuickActionsSectionState();
}

class _ProfileQuickActionsSectionState
    extends State<ProfileQuickActionsSection> {
  bool _remindersEnabled = true;

  @override
  Widget build(BuildContext context) {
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
      child: Column(
        children: [
          // طلباتي السابقة
          _ListRow(
            title: 'طلباتي السابقة',
            subtitle: 'متابعة الشحنات وسجل الطلبات المكتملة',
            trailing: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 13.sp,
              color: AppColors.textSecondaryColor,
            ),
            onTap: widget.onOrdersTap ??
                () => MessageUtils.showSnackBar('جاري فتح سجل الطلبات...'),
          ),
          Divider(color: AppColors.borderColor, height: 1.h),

          // روتيني العلاجي المعتمد
          _ListRow(
            title: 'روتيني العلاجي المعتمد',
            subtitle: 'روتين النضارة وترميم الحاجز (AM / PM)',
            trailing: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 13.sp,
              color: AppColors.textSecondaryColor,
            ),
            onTap: widget.onRoutineTap ??
                () => MessageUtils.showSnackBar('جاري فتح الروتين العلاجي...'),
          ),
          Divider(color: AppColors.borderColor, height: 1.h),

          // قائمة أمنياتي
          _ListRow(
            title: 'قائمة أمنياتي',
            subtitle: 'المنتجات المحفوظة للشراء لاحقاً',
            trailing: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 13.sp,
              color: AppColors.textSecondaryColor,
            ),
            onTap: widget.onWishlistTap ??
                () => MessageUtils.showSnackBar('جاري فتح قائمة الأمنيات...'),
          ),
          Divider(color: AppColors.borderColor, height: 1.h),

          // عناوين التوصيل
          _ListRow(
            title: 'عناوين التوصيل',
            subtitle: 'إدارة عناوين الشحن الافتراضية',
            trailing: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 13.sp,
              color: AppColors.textSecondaryColor,
            ),
            onTap: widget.onAddressesTap ??
                () => MessageUtils.showSnackBar('عناوين التوصيل مسجلة'),
          ),
          Divider(color: AppColors.borderColor, height: 1.h),

          // تذكيرات الروتين اليومي
          _ListRow(
            title: 'تذكيرات الروتين اليومي',
            subtitle: 'صباحاً (8:00 ص) ومساءً (10:00 م)',
            trailing: Switch.adaptive(
              value: _remindersEnabled,
              activeColor: AppColors.berryColor,
              onChanged: (val) {
                setState(() => _remindersEnabled = val);
                MessageUtils.showSnackBar(
                  val
                      ? 'تم تفعيل تذكيرات الروتين اليومي'
                      : 'تم إيقاف تذكيرات الروتين',
                  backgroundColor: AppColors.berryColor,
                );
              },
            ),
            onTap: () {
              setState(() => _remindersEnabled = !_remindersEnabled);
            },
          ),
          Divider(color: AppColors.borderColor, height: 1.h),

          // جولة الترحيب والتهيئة
          _ListRow(
            title: 'جولة الترحيب بالخدمة (Onboarding)',
            subtitle: 'إعادة استعراض فلسفة العناية الكورية',
            trailing: Icon(
              Icons.arrow_forward_ios_rounded,
              size: 13.sp,
              color: AppColors.textSecondaryColor,
            ),
            onTap: () => Go.to(const OnboardingView()),
          ),
        ],
      ),
    );
  }
}

class _ListRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget trailing;
  final VoidCallback onTap;

  const _ListRow({
    required this.title,
    required this.subtitle,
    required this.trailing,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: getTextStyle().s12.w700.textPrimaryColor,
                  ),
                  2.szH,
                  Text(
                    subtitle,
                    style: getTextStyle().s10.w400.textSecondaryColor,
                  ),
                ],
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
