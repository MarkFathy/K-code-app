import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:shimmer/shimmer.dart';

class HomeShimmerWidget extends StatelessWidget {
  const HomeShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.surfaceWarmColor,
      highlightColor: AppColors.whiteColor,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionHeaderPlaceholder(),
            14.szH,
            SizedBox(
              height: 230.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 3,
                separatorBuilder: (_, _) => 12.szW,
                itemBuilder: (_, _) => _box(width: 155.w, height: 230.h, radius: 14.r),
              ),
            ),
            24.szH,
            _sectionHeaderPlaceholder(),
            14.szH,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 6,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10.w,
                mainAxisSpacing: 12.h,
                childAspectRatio: 0.95,
              ),
              itemBuilder: (_, _) => _box(radius: 12.r),
            ),
            24.szH,
            _box(width: double.infinity, height: 120.h, radius: 14.r),
            24.szH,
            _sectionHeaderPlaceholder(),
            14.szH,
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 6,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10.w,
                mainAxisSpacing: 10.h,
                childAspectRatio: 2.5,
              ),
              itemBuilder: (_, _) => _box(radius: 10.r),
            ),
            24.szH,
            _sectionHeaderPlaceholder(),
            12.szH,
            ...List.generate(
              3,
              (_) => Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: _box(width: double.infinity, height: 52.h, radius: 12.r),
              ),
            ),
            16.szH,
          ],
        ),
      ),
    );
  }

  Widget _sectionHeaderPlaceholder() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _box(width: 160.w, height: 18.h, radius: 6.r),
        6.szH,
        _box(width: 220.w, height: 12.h, radius: 6.r),
      ],
    );
  }

  Widget _box({double? width, double? height, required double radius}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
  SizedBox get szW => SizedBox(width: toDouble().w);
}
