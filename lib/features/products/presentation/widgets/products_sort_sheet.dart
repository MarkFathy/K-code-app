import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class ProductsSortSheet extends StatelessWidget {
  final ProductSort current;

  const ProductsSortSheet({super.key, required this.current});

  static Future<ProductSort?> show(
    BuildContext context, {
    required ProductSort current,
  }) {
    return showModalBottomSheet<ProductSort>(
      context: context,
      backgroundColor: AppColors.whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => ProductsSortSheet(current: current),
    );
  }

  @override
  Widget build(BuildContext context) {
    final options = <ProductSort, String>{
      ProductSort.newest: LocaleKeys.sortNewest,
      ProductSort.priceLow: LocaleKeys.sortPriceLow,
      ProductSort.priceHigh: LocaleKeys.sortPriceHigh,
      ProductSort.topRated: LocaleKeys.sortTopRated,
    };

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocaleKeys.productsSort,
              style: getTextStyle().s18.w700.textPrimaryColor,
            ),
            12.szH,
            ...options.entries.map(
              (entry) => InkWell(
                onTap: () => Navigator.of(context).pop(entry.key),
                borderRadius: BorderRadius.circular(12.r),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 4.w),
                  child: Row(
                    children: [
                      Icon(
                        current == entry.key
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_unchecked_rounded,
                        size: 20.sp,
                        color: current == entry.key
                            ? AppColors.berryColor
                            : AppColors.textSecondaryColor,
                      ),
                      12.szW,
                      Text(
                        entry.value,
                        style: getTextStyle().s14.w500.textPrimaryColor,
                      ),
                    ],
                  ),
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