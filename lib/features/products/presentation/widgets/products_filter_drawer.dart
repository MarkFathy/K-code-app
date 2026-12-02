import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/auth/domain/entities/skin_type_entity.dart';
import 'package:k_code/features/home/domain/entities/brand_entity.dart';
import 'package:k_code/features/home/domain/entities/category_entity.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';

class ProductsFilterDrawer extends StatefulWidget {
  final ProductFilterEntity current;
  final List<CategoryEntity> categories;
  final List<SkinTypeEntity> skinTypes;
  final List<BrandEntity> brands;
  final ValueChanged<ProductFilterEntity> onApply;
  final VoidCallback onClearAll;

  const ProductsFilterDrawer({
    super.key,
    required this.current,
    required this.categories,
    required this.skinTypes,
    required this.brands,
    required this.onApply,
    required this.onClearAll,
  });

  @override
  State<ProductsFilterDrawer> createState() => _ProductsFilterDrawerState();
}

class _ProductsFilterDrawerState extends State<ProductsFilterDrawer> {
  int? _categoryId;
  int? _skinTypeId;
  int? _brandId;
  bool _sensitiveOnly = false;
  double? _minPrice;
  double? _maxPrice;

  late final TextEditingController _minPriceController;
  late final TextEditingController _maxPriceController;

  @override
  void initState() {
    super.initState();
    _minPriceController = TextEditingController();
    _maxPriceController = TextEditingController();
    _syncFromWidget();
  }

  @override
  void didUpdateWidget(covariant ProductsFilterDrawer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.current != widget.current) {
      _syncFromWidget();
    }
  }

  @override
  void dispose() {
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  void _syncFromWidget() {
    _categoryId = widget.current.categoryId;
    _skinTypeId = widget.current.skinTypeId;
    _brandId = widget.current.brandId;
    _sensitiveOnly = widget.current.sensitiveOnly;
    _minPrice = widget.current.minPrice;
    _maxPrice = widget.current.maxPrice;
    _minPriceController.text =
        _minPrice != null ? _formatPrice(_minPrice!) : '';
    _maxPriceController.text =
        _maxPrice != null ? _formatPrice(_maxPrice!) : '';
  }

  String _formatPrice(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toString();

  _PricePreset get _selectedPricePreset {
    if (_minPrice == null && _maxPrice == null) return _PricePreset.all;
    if (_minPrice == null && _maxPrice == 80) return _PricePreset.under80;
    if (_minPrice == 80 && _maxPrice == 120) return _PricePreset.p80to120;
    if (_minPrice == 120 && _maxPrice == 150) return _PricePreset.p120to150;
    if (_minPrice == 150 && _maxPrice == null) return _PricePreset.above150;
    return _PricePreset.custom;
  }

  void _selectPricePreset(_PricePreset preset) {
    setState(() {
      switch (preset) {
        case _PricePreset.all:
          _minPrice = null;
          _maxPrice = null;
        case _PricePreset.under80:
          _minPrice = null;
          _maxPrice = 80;
        case _PricePreset.p80to120:
          _minPrice = 80;
          _maxPrice = 120;
        case _PricePreset.p120to150:
          _minPrice = 120;
          _maxPrice = 150;
        case _PricePreset.above150:
          _minPrice = 150;
          _maxPrice = null;
        case _PricePreset.custom:
          break;
      }
      _minPriceController.text =
          _minPrice != null ? _formatPrice(_minPrice!) : '';
      _maxPriceController.text =
          _maxPrice != null ? _formatPrice(_maxPrice!) : '';
    });
  }

  void _applyAndClose() {
    final parsedMin = double.tryParse(_minPriceController.text.trim());
    final parsedMax = double.tryParse(_maxPriceController.text.trim());
    final effectiveMin = parsedMin ?? _minPrice;
    final effectiveMax = parsedMax ?? _maxPrice;

    widget.onApply(
      widget.current.copyWith(
        categoryId: _categoryId,
        clearCategory: _categoryId == null,
        skinTypeId: _skinTypeId,
        clearSkinType: _skinTypeId == null,
        brandId: _brandId,
        clearBrand: _brandId == null,
        sensitiveOnly: _sensitiveOnly,
        minPrice: effectiveMin,
        clearMinPrice: effectiveMin == null,
        maxPrice: effectiveMax,
        clearMaxPrice: effectiveMax == null,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    return Drawer(
      width: screenWidth * 0.84,
      backgroundColor: AppColors.whiteColor,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            Divider(
              height: 1.h,
              color: AppColors.borderColor.withValues(alpha: 0.5),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                children: [
                  if (widget.categories.isNotEmpty)
                    _buildRadioAccordion<int?>(
                      title: LocaleKeys.productsFilterProductType,
                      selectedValue: _categoryId,
                      options: [
                        _RadioOption(value: null, label: LocaleKeys.all),
                        ...widget.categories.map(
                          (c) => _RadioOption(value: c.id, label: c.title),
                        ),
                      ],
                      onChanged: (val) => setState(() => _categoryId = val),
                    ),
                  if (widget.skinTypes.isNotEmpty)
                    _buildRadioAccordion<int?>(
                      title: LocaleKeys.productsFilterSkinType,
                      initiallyExpanded: true,
                      selectedValue: _skinTypeId,
                      options: [
                        _RadioOption(value: null, label: LocaleKeys.all),
                        ...widget.skinTypes.map(
                          (s) => _RadioOption(value: s.id, label: s.name),
                        ),
                      ],
                      onChanged: (val) => setState(() => _skinTypeId = val),
                    ),
                  _buildRadioAccordion<bool>(
                    title: LocaleKeys.productsFilterSensitivity,
                    selectedValue: _sensitiveOnly,
                    options: [
                      _RadioOption(value: false, label: LocaleKeys.all),
                      _RadioOption(
                        value: true,
                        label: LocaleKeys.productsFilterSensitiveOnly,
                      ),
                    ],
                    onChanged: (val) => setState(() => _sensitiveOnly = val),
                  ),
                  _buildPriceAccordion(),
                  if (widget.brands.isNotEmpty)
                    _buildRadioAccordion<int?>(
                      title: LocaleKeys.productsFilterBrand,
                      selectedValue: _brandId,
                      options: [
                        _RadioOption(value: null, label: LocaleKeys.all),
                        ...widget.brands.map(
                          (b) => _RadioOption(value: b.id, label: b.name),
                        ),
                      ],
                      onChanged: (val) => setState(() => _brandId = val),
                    ),
                ],
              ),
            ),
            _buildBottomActions(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              LocaleKeys.productsFilterDrawerTitle,
              style: getTextStyle().s16.w700.textPrimaryColor,
            ),
          ),
          InkWell(
            onTap: () => Navigator.of(context).pop(),
            borderRadius: BorderRadius.circular(18.r),
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Icon(
                Icons.close_rounded,
                size: 22.sp,
                color: AppColors.textPrimaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceAccordion() {
    final selected = _selectedPricePreset;
    final options = <_RadioOption<_PricePreset>>[
      _RadioOption(value: _PricePreset.all, label: LocaleKeys.all),
      _RadioOption(
        value: _PricePreset.under80,
        label: LocaleKeys.productsFilterPriceUnder80,
      ),
      _RadioOption(
        value: _PricePreset.p80to120,
        label: LocaleKeys.productsFilterPrice80To120,
      ),
      _RadioOption(
        value: _PricePreset.p120to150,
        label: LocaleKeys.productsFilterPrice120To150,
      ),
      _RadioOption(
        value: _PricePreset.above150,
        label: LocaleKeys.productsFilterPriceAbove150,
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.borderColor.withValues(alpha: 0.45),
            width: 1.h,
          ),
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(vertical: 4.h),
          childrenPadding: EdgeInsets.only(bottom: 14.h),
          iconColor: AppColors.textSecondaryColor,
          collapsedIconColor: AppColors.textSecondaryColor,
          title: Text(
            LocaleKeys.productsFilterPriceTitle,
            style: getTextStyle().s14.w700.textPrimaryColor,
          ),
          children: [
            ...options.map(
              (opt) => _buildRadioRow(
                label: opt.label,
                isSelected: opt.value == selected,
                onTap: () => _selectPricePreset(opt.value),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              child: Divider(
                height: 1.h,
                color: AppColors.borderColor.withValues(alpha: 0.6),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: _buildPriceInput(
                    controller: _minPriceController,
                    hint: LocaleKeys.productsFilterPriceFrom,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 6.w),
                  child: Text(
                    '-',
                    style: getTextStyle().s14.w600.textSecondaryColor,
                  ),
                ),
                Expanded(
                  child: _buildPriceInput(
                    controller: _maxPriceController,
                    hint: LocaleKeys.productsFilterPriceTo,
                  ),
                ),
                8.szW,
                SizedBox(
                  height: 40.h,
                  child: ElevatedButton(
                    onPressed: _applyAndClose,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryColor,
                      foregroundColor: AppColors.whiteColor,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(horizontal: 14.w),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                    ),
                    child: Text(
                      LocaleKeys.productsFilterPriceApply,
                      style: getTextStyle().whiteColor.s12.w600,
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

  Widget _buildPriceInput({
    required TextEditingController controller,
    required String hint,
  }) {
    return SizedBox(
      height: 40.h,
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textAlign: TextAlign.center,
        onChanged: (_) {
          setState(() {
            _minPrice = double.tryParse(_minPriceController.text.trim());
            _maxPrice = double.tryParse(_maxPriceController.text.trim());
          });
        },
        style: getTextStyle().s12.w500.textPrimaryColor,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: getTextStyle().s12.w400.textSecondaryColor,
          isDense: true,
          contentPadding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              color: AppColors.borderColor.withValues(alpha: 0.9),
              width: 1.w,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: BorderSide(
              color: AppColors.berryColor,
              width: 1.2.w,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRadioAccordion<T>({
    required String title,
    required T selectedValue,
    required List<_RadioOption<T>> options,
    required ValueChanged<T> onChanged,
    bool initiallyExpanded = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.borderColor.withValues(alpha: 0.45),
            width: 1.h,
          ),
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          tilePadding: EdgeInsets.symmetric(vertical: 4.h),
          childrenPadding: EdgeInsets.only(bottom: 12.h),
          iconColor: AppColors.textSecondaryColor,
          collapsedIconColor: AppColors.textSecondaryColor,
          title: Text(
            title,
            style: getTextStyle().s14.w700.textPrimaryColor,
          ),
          children: options
              .map(
                (opt) => _buildRadioRow(
                  label: opt.label,
                  isSelected: opt.value == selectedValue,
                  onTap: () => onChanged(opt.value),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildRadioRow({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 4.h),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 11.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.berryColor.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: getTextStyle().s13.copyWith(
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected
                          ? AppColors.berryColor
                          : AppColors.textPrimaryColor,
                    ),
              ),
            ),
            Container(
              width: 20.w,
              height: 20.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.berryColor
                      : AppColors.textSecondaryColor.withValues(alpha: 0.5),
                  width: 1.5.w,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10.w,
                        height: 10.w,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.berryColor,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 14.h),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        border: Border(
          top: BorderSide(
            color: AppColors.borderColor.withValues(alpha: 0.5),
            width: 1.h,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 44.h,
              child: OutlinedButton(
                onPressed: () {
                  widget.onClearAll();
                  Navigator.of(context).pop();
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: AppColors.borderColor,
                    width: 1.w,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Text(
                  LocaleKeys.productsClearAll,
                  style: getTextStyle().s13.w600.textSecondaryColor,
                ),
              ),
            ),
          ),
          12.szW,
          Expanded(
            child: SizedBox(
              height: 44.h,
              child: ElevatedButton(
                onPressed: _applyAndClose,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.whiteColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
                child: Text(
                  LocaleKeys.productsShowResults,
                  style: getTextStyle().whiteColor.s13.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _PricePreset { all, under80, p80to120, p120to150, above150, custom }

class _RadioOption<T> {
  final T value;
  final String label;

  const _RadioOption({required this.value, required this.label});
}

extension on num {
  SizedBox get szW => SizedBox(width: toDouble().w);
}
