import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomePromoBannerWidget extends StatelessWidget {
  final VoidCallback? onShopOffers;

  const HomePromoBannerWidget({super.key, this.onShopOffers});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 22.h),
      decoration: BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.15),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
            decoration: BoxDecoration(
              color: AppColors.berryColor,
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              'SPECIAL OFFER',
              style: getTextStyle().whiteColor.s10.w600,
            ),
          ),
          10.szH,
          Text(
            LocaleKeys.homeSpecialOffer,
            style: getTextStyle().whiteColor.s16.w700,
          ),
          6.szH,
          Text(
            LocaleKeys.homeSpecialOfferSubtitle,
            style: getTextStyle()
                .s12
                .w400
                .copyWith(color: AppColors.whiteColor.withValues(alpha: 0.85)),
          ),
          16.szH,
          ElevatedButton(
            onPressed: onShopOffers ?? () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.whiteColor,
              foregroundColor: AppColors.primaryColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
              padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 10.h),
            ),
            child: Text(
              LocaleKeys.homeShopOffers,
              style: getTextStyle().s12.w700.textPrimaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}
