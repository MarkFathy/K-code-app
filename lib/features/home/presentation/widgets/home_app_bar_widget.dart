import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/src/config/res/assets.gen.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/core/extensions/images_extension.dart';

class HomeAppBarWidget extends StatelessWidget {
  final VoidCallback? onCartTap;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onProfileTap;

  const HomeAppBarWidget({
    super.key,
    this.onCartTap,
    this.onWishlistTap,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.whiteColor,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.menu_rounded,
                  size: 24.sp,
                  color: AppColors.textPrimaryColor,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              12.szW,
              AppAssets.svg.logo.toSVG(height: 18.h),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: onWishlistTap,
                icon: Icon(
                  Icons.favorite_outline_rounded,
                  size: 22.sp,
                  color: AppColors.textPrimaryColor,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              14.szW,
              IconButton(
                onPressed: onCartTap,
                icon: Icon(
                  Icons.shopping_bag_outlined,
                  size: 22.sp,
                  color: AppColors.textPrimaryColor,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              14.szW,
              InkWell(
                onTap: onProfileTap,
                borderRadius: BorderRadius.circular(16.r),
                child: Container(
                  width: 32.r,
                  height: 32.r,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.borderColor,
                      width: 1.w,
                    ),
                  ),
                  child: Icon(
                    Icons.person_outline_rounded,
                    size: 18.sp,
                    color: AppColors.textPrimaryColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

extension on num {
  SizedBox get szW => SizedBox(width: toDouble().w);
}
