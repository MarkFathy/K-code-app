import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomeFeaturesSection extends StatelessWidget {
  const HomeFeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final features = [
      _FeatureData(
        icon: Icons.verified_user_outlined,
        title: LocaleKeys.homeOriginalProducts,
        desc: LocaleKeys.homeOriginalProductsDesc,
      ),
      _FeatureData(
        icon: Icons.local_shipping_outlined,
        title: LocaleKeys.homeFastDelivery,
        desc: LocaleKeys.homeFastDeliveryDesc,
      ),
      _FeatureData(
        icon: Icons.support_agent_outlined,
        title: LocaleKeys.homeFreeConsultation,
        desc: LocaleKeys.homeFreeConsultationDesc,
      ),
      _FeatureData(
        icon: Icons.lock_outline_rounded,
        title: LocaleKeys.homeSecurePayment,
        desc: LocaleKeys.homeSecurePaymentDesc,
      ),
    ];

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: AppColors.borderColor.withValues(alpha: 0.6),
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocaleKeys.homeWhyChooseUs,
            style: getTextStyle().s15.w700.textPrimaryColor,
          ),
          14.szH,
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: features.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 12.h,
              childAspectRatio: 1.25,
            ),
            itemBuilder: (context, index) {
              final item = features[index];
              return Container(
                padding: EdgeInsets.all(10.w),
                decoration: BoxDecoration(
                  color: AppColors.canvasColor.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item.icon,
                      size: 22.sp,
                      color: AppColors.berryColor,
                    ),
                    6.szH,
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: getTextStyle().s11.w700.textPrimaryColor,
                    ),
                    3.szH,
                    Text(
                      item.desc,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: getTextStyle().s10.w400.textSecondaryColor,
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FeatureData {
  final IconData icon;
  final String title;
  final String desc;

  const _FeatureData({
    required this.icon,
    required this.title,
    required this.desc,
  });
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}
