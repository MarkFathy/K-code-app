import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:shimmer/shimmer.dart';

class AppShimmer extends StatelessWidget {
  final Widget child;

  const AppShimmer({super.key, required this.child});

  static Widget box({
    double? width,
    double? height,
    double radius = 10,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(radius.r),
      ),
    );
  }

  static Widget productsGrid({int itemCount = 6}) {
    return AppShimmer(
      child: GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        physics: const NeverScrollableScrollPhysics(),
        itemCount: itemCount,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12.w,
          mainAxisSpacing: 14.h,
          childAspectRatio: 0.56,
        ),
        itemBuilder: (_, _) => Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColors.whiteColor.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(14.r),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 5,
                child: box(width: double.infinity, radius: 10),
              ),
              10.szH,
              box(width: 70.w, height: 10.h, radius: 4),
              6.szH,
              box(width: double.infinity, height: 12.h, radius: 4),
              4.szH,
              box(width: 100.w, height: 12.h, radius: 4),
              10.szH,
              box(width: 60.w, height: 14.h, radius: 4),
              8.szH,
              box(width: double.infinity, height: 34.h, radius: 8),
            ],
          ),
        ),
      ),
    );
  }

  static Widget productDetails() {
    return AppShimmer(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            box(width: double.infinity, height: 300.h, radius: 18),
            16.szH,
            Row(
              children: [
                box(width: 80.w, height: 24.h, radius: 8),
                10.szW,
                box(width: 110.w, height: 24.h, radius: 8),
              ],
            ),
            12.szH,
            box(width: double.infinity, height: 20.h, radius: 6),
            8.szH,
            box(width: 220.w, height: 18.h, radius: 6),
            14.szH,
            box(width: 120.w, height: 24.h, radius: 6),
            16.szH,
            box(width: double.infinity, height: 80.h, radius: 12),
            16.szH,
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: List.generate(
                4,
                (_) => box(width: 85.w, height: 30.h, radius: 20),
              ),
            ),
            18.szH,
            ...List.generate(
              3,
              (_) => Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: box(width: double.infinity, height: 54.h, radius: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget listCards({int itemCount = 3, double height = 84}) {
    return AppShimmer(
      child: Column(
        children: List.generate(
          itemCount,
          (_) => Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: box(width: double.infinity, height: height.h, radius: 12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceWarmColor,
      highlightColor: AppColors.whiteColor,
      child: child,
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
  SizedBox get szW => SizedBox(width: toDouble().w);
}
