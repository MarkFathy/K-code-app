import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/products/presentation/views/product_details_view.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/navigation/navigator.dart';

class HomeProductCardWidget extends StatelessWidget {
  final ProductEntity product;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onAddToCart;
  final VoidCallback? onTap;

  const HomeProductCardWidget({
    super.key,
    required this.product,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onAddToCart,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Go.to(ProductDetailsView(productId: product.id)),
      child: Container(
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: AppColors.borderColor.withValues(alpha: 0.6),
          width: 1.w,
        ),
      ),
      padding: EdgeInsets.all(10.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10.r),
                child: AspectRatio(
                  aspectRatio: 1.0,
                  child: CachedNetworkImage(
                    imageUrl: product.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: AppColors.surfaceWarmColor,
                      child: Center(
                        child: Icon(
                          Icons.image_outlined,
                          size: 28.sp,
                          color: AppColors.borderColor,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.surfaceWarmColor,
                      child: Center(
                        child: Icon(
                          Icons.broken_image_outlined,
                          size: 28.sp,
                          color: AppColors.borderColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (product.discountTag != null)
                PositionedDirectional(
                  top: 6.h,
                  start: 6.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                    decoration: BoxDecoration(
                      color: AppColors.berryColor,
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      product.discountTag!,
                      style: getTextStyle().whiteColor.s10.w600,
                    ),
                  ),
                ),
              PositionedDirectional(
                top: 4.h,
                end: 4.w,
                child: InkWell(
                  onTap: onToggleFavorite,
                  borderRadius: BorderRadius.circular(16.r),
                  child: Container(
                    padding: EdgeInsets.all(5.r),
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFavorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_outline_rounded,
                      size: 16.sp,
                      color: isFavorite
                          ? AppColors.berryColor
                          : AppColors.textSecondaryColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
          8.szH,
          Text(
            product.brand,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: getTextStyle().s10.w600.textSecondaryColor,
          ),
          4.szH,
          SizedBox(
            height: 34.h,
            child: Text(
              product.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: getTextStyle().s12.w500.textPrimaryColor,
            ),
          ),
          6.szH,
          Row(
            children: [
              Icon(
                Icons.star_rounded,
                size: 14.sp,
                color: AppColors.yellowDarkColor,
              ),
              3.szW,
              Text(
                product.rating.toStringAsFixed(1),
                style: getTextStyle().s11.w600.textPrimaryColor,
              ),
              4.szW,
              Text(
                '(${product.reviewsCount})',
                style: getTextStyle().s10.w400.textSecondaryColor,
              ),
            ],
          ),
          8.szH,
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6.w,
            children: [
              Text(
                '${product.price.toStringAsFixed(3)} ${LocaleKeys.currencyOmr}',
                style: getTextStyle().s13.w700.berryColor,
              ),
              if (product.oldPrice != null)
                Text(
                  product.oldPrice!.toStringAsFixed(3),
                  style: getTextStyle().s10.w400.textSecondaryColor.lineThrough,
                ),
            ],
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 36.h,
            child: ElevatedButton(
              onPressed: onAddToCart,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: AppColors.whiteColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
                padding: EdgeInsets.zero,
              ),
              child: Text(
                LocaleKeys.homeAddToCart,
                style: getTextStyle().whiteColor.s12.w600,
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
  SizedBox get szW => SizedBox(width: toDouble().w);
}
