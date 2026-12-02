import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/home/presentation/widgets/home_product_card_widget.dart';
import 'package:k_code/features/home/presentation/widgets/home_section_header_widget.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class HomeBestSellersSection extends StatelessWidget {
  final List<ProductEntity> products;
  final Set<int> favoriteProductIds;
  final ValueChanged<int> onToggleFavorite;
  final ValueChanged<ProductEntity> onAddToCart;
  final VoidCallback? onViewAll;

  const HomeBestSellersSection({
    super.key,
    required this.products,
    required this.favoriteProductIds,
    required this.onToggleFavorite,
    required this.onAddToCart,
    this.onViewAll,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HomeSectionHeaderWidget(
          title: LocaleKeys.homeBestSellers,
          subtitle: LocaleKeys.homeBestSellersSubtitle,
          onViewAll: onViewAll,
        ),
        14.szH,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: products.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 14.h,
              childAspectRatio: 0.46,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return HomeProductCardWidget(
                product: product,
                isFavorite: favoriteProductIds.contains(product.id),
                onToggleFavorite: () => onToggleFavorite(product.id),
                onAddToCart: () => onAddToCart(product),
              );
            },
          ),
        ),
        16.szH,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SizedBox(
            height: 46.h,
            child: OutlinedButton(
              onPressed: onViewAll ?? () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.berryColor,
                side: BorderSide(
                  color: AppColors.berryColor,
                  width: 1.2.w,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Text(
                LocaleKeys.homeViewAllProducts,
                style: getTextStyle().s13.w600.berryColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
}
