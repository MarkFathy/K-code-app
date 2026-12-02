import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/home/domain/entities/brand_entity.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class ProductsFilterSheet extends StatefulWidget {
  final ProductFilterEntity current;
  final List<BrandEntity> brands;

  const ProductsFilterSheet({
    super.key,
    required this.current,
    required this.brands,
  });

  static Future<ProductFilterEntity?> show(
    BuildContext context, {
    required ProductFilterEntity current,
    required List<BrandEntity> brands,
  }) {
    return showModalBottomSheet<ProductFilterEntity>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.whiteColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (_) => ProductsFilterSheet(current: current, brands: brands),
    );
  }

  @override
  State<ProductsFilterSheet> createState() => _ProductsFilterSheetState();
}

class _ProductsFilterSheetState extends State<ProductsFilterSheet> {
  late final TextEditingController _minController;
  late final TextEditingController _maxController;
  late double _rating;
  late int? _brandId;

  @override
  void initState() {
    super.initState();
    _minController =
        TextEditingController(text: widget.current.minPrice?.toString() ?? '');
    _maxController =
        TextEditingController(text: widget.current.maxPrice?.toString() ?? '');
    _rating = widget.current.minRating;
    _brandId = widget.current.brandId;
  }

  @override
  void dispose() {
    _minController.dispose();
    _maxController.dispose();
    super.dispose();
  }

  void _apply() {
    final filter = widget.current.copyWith(
      minPrice: double.tryParse(_minController.text.trim()),
      maxPrice: double.tryParse(_maxController.text.trim()),
      minRating: _rating,
      brandId: _brandId,
      clearMinPrice: _minController.text.trim().isEmpty,
      clearMaxPrice: _maxController.text.trim().isEmpty,
      clearBrand: _brandId == null,
    );
    Navigator.of(context).pop(filter);
  }

  void _reset() {
    _minController.clear();
    _maxController.clear();
    setState(() {
      _rating = 0;
      _brandId = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final ratingOptions = <double>[0, 3, 4, 4.5];
    final brands = widget.brands;

    return Padding(
      padding: EdgeInsets.only(
        left: 20.w,
        right: 20.w,
        top: 18.h,
        bottom: MediaQuery.viewInsetsOf(context).bottom + 16.h,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  LocaleKeys.productsFilter,
                  style: getTextStyle().s18.w700.textPrimaryColor,
                ),
                InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  borderRadius: BorderRadius.circular(16.r),
                  child: Icon(
                    Icons.close_rounded,
                    size: 22.sp,
                    color: AppColors.textSecondaryColor,
                  ),
                ),
              ],
            ),
            16.szH,
            Text(
              LocaleKeys.productsPriceRange,
              style: getTextStyle().s13.w600.textPrimaryColor,
            ),
            8.szH,
            Row(
              children: [
                Expanded(child: _priceField(_minController, LocaleKeys.productsMinPrice)),
                12.szW,
                Expanded(child: _priceField(_maxController, LocaleKeys.productsMaxPrice)),
              ],
            ),
            18.szH,
            Text(
              LocaleKeys.productsRating,
              style: getTextStyle().s13.w600.textPrimaryColor,
            ),
            8.szH,
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: ratingOptions.map((value) {
                final label = value == 0
                    ? LocaleKeys.productsAny
                    : '$value+';
                return _choiceChip(
                  label: label,
                  selected: _rating == value,
                  onTap: () => setState(() => _rating = value),
                );
              }).toList(),
            ),
            18.szH,
            Text(
              LocaleKeys.productsBrand,
              style: getTextStyle().s13.w600.textPrimaryColor,
            ),
            8.szH,
            Wrap(
              spacing: 8.w,
              runSpacing: 8.h,
              children: [
                _choiceChip(
                  label: LocaleKeys.productsAllBrands,
                  selected: _brandId == null,
                  onTap: () => setState(() => _brandId = null),
                ),
                ...brands.map(
                  (brand) => _choiceChip(
                    label: brand.name,
                    selected: _brandId == brand.id,
                    onTap: () => setState(() => _brandId = brand.id),
                  ),
                ),
              ],
            ),
            22.szH,
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 46.h,
                    child: OutlinedButton(
                      onPressed: _reset,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.berryColor,
                        side: BorderSide(color: AppColors.berryColor, width: 1.2.w),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        LocaleKeys.productsReset,
                        style: getTextStyle().s13.w600.berryColor,
                      ),
                    ),
                  ),
                ),
                12.szW,
                Expanded(
                  child: SizedBox(
                    height: 46.h,
                    child: ElevatedButton(
                      onPressed: _apply,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: AppColors.whiteColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                      ),
                      child: Text(
                        LocaleKeys.productsApply,
                        style: getTextStyle().whiteColor.s13.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceField(TextEditingController controller, String hint) {
    return Container(
      height: 46.h,
      decoration: BoxDecoration(
        color: AppColors.canvasColor.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColors.borderColor, width: 1.w),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Center(
        child: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: getTextStyle().s13.textPrimaryColor,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: getTextStyle().s12.w400.textSecondaryColor,
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }

  Widget _choiceChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.berryColor.withValues(alpha: 0.12)
              : AppColors.canvasColor.withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: selected ? AppColors.berryColor : AppColors.borderColor,
            width: 1.w,
          ),
        ),
        child: Text(
          label,
          style: getTextStyle()
              .s12
              .w600
              .copyWith(
                color: selected
                    ? AppColors.berryColor
                    : AppColors.textPrimaryColor,
              ),
        ),
      ),
    );
  }
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
  SizedBox get szW => SizedBox(width: toDouble().w);
}