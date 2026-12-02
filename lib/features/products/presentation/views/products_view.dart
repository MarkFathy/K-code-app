import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_state.dart';
import 'package:k_code/features/home/domain/entities/category_entity.dart';
import 'package:k_code/features/home/presentation/widgets/home_product_card_widget.dart';
import 'package:k_code/features/products/presentation/cubit/products_cubit.dart';
import 'package:k_code/features/products/presentation/cubit/products_state.dart';
import 'package:k_code/features/products/presentation/widgets/products_filter_drawer.dart';
import 'package:k_code/features/products/presentation/widgets/products_sort_sheet.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  late final TextEditingController _searchController;
  late final ScrollController _scrollController;
  bool _showSearchField = false;
  bool _showScrollToTop = false;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl.get<FavoritesCubit>(),
      child: BlocProvider(
        create: (_) => sl<ProductsCubit>(),
        child: BlocBuilder<ProductsCubit, ProductsState>(
          builder: (context, state) {
            final cubit = context.read<ProductsCubit>();
            return AppScaffold(
              backgroundColor: AppColors.canvasColor,
              safeTop: true,
              floatingActionButton: _showScrollToTop
                  ? ElevatedButton(
                      onPressed: _scrollToTop,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: AppColors.whiteColor,
                        elevation: 4,
                        shape: const CircleBorder(),
                        padding: EdgeInsets.all(12.w),
                        minimumSize: Size(44.w, 44.w),
                      ),
                      child: Icon(
                        Icons.arrow_upward_rounded,
                        size: 20.sp,
                      ),
                    )
                  : null,
              endDrawer: ProductsFilterDrawer(
                current: state.filter,
                categories: state.categories,
                skinTypes: state.skinTypes,
                brands: state.brands,
                onApply: cubit.applyFilter,
                onClearAll: cubit.resetFilter,
              ),
              body: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(context),
                  _buildDiscoverSubtitle(),
                  if (state.categories.isNotEmpty)
                    _buildCategoryPills(context, state),
                  _buildProductsTitle(),
                  _buildActionRow(context, state),
                  if (_showSearchField) _buildInlineSearchBar(context),
                  if (state.filter.hasActiveFilters)
                    _buildActiveFiltersBar(context, state),
                  Expanded(
                    child: switch (state.status) {
                      ProductsStatus.initial ||
                      ProductsStatus.loading =>
                        _buildLoading(),
                      ProductsStatus.error => _buildError(context, state),
                      ProductsStatus.loaded => state.products.isEmpty
                          ? _buildEmpty()
                          : _buildGrid(context, state),
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(8.w, 6.h, 16.w, 2.h),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Go.back(),
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20.sp,
              color: AppColors.textPrimaryColor,
            ),
          ),
          Text(
            LocaleKeys.homeViewAllProducts,
            style: getTextStyle().s16.w700.textPrimaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildDiscoverSubtitle() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 2.h, 16.w, 12.h),
      child: Text(
        LocaleKeys.productsDiscoverSubtitle,
        style: getTextStyle().s13.w400.textSecondaryColor,
      ),
    );
  }

  Widget _buildCategoryPills(BuildContext context, ProductsState state) {
    final cubit = context.read<ProductsCubit>();
    return SizedBox(
      height: 54.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: state.categories.length,
        separatorBuilder: (_, _) => 10.szW,
        itemBuilder: (context, index) {
          final CategoryEntity cat = state.categories[index];
          final isSelected = state.filter.categoryId == cat.id;
          final imageUrl = cat.imageUrl;

          return InkWell(
            onTap: () => cubit.selectCategory(cat.id),
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.berryColor.withValues(alpha: 0.08)
                    : AppColors.whiteColor,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isSelected
                      ? AppColors.berryColor
                      : AppColors.borderColor.withValues(alpha: 0.7),
                  width: isSelected ? 1.5.w : 1.w,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    cat.title,
                    style: getTextStyle().s13.copyWith(
                          fontWeight:
                              isSelected ? FontWeight.w700 : FontWeight.w500,
                          color: isSelected
                              ? AppColors.berryColor
                              : AppColors.textPrimaryColor,
                        ),
                  ),
                  if (imageUrl != null && imageUrl.isNotEmpty) ...[
                    10.szW,
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6.r),
                      child: CachedNetworkImage(
                        imageUrl: imageUrl,
                        width: 34.w,
                        height: 34.w,
                        fit: BoxFit.contain,
                        placeholder: (_, _) => SizedBox(
                          width: 34.w,
                          height: 34.w,
                        ),
                        errorWidget: (_, _, _) => const SizedBox.shrink(),
                      ),
                    ),
                  ],
                  if (isSelected) ...[
                    6.szW,
                    Icon(
                      Icons.check_rounded,
                      size: 16.sp,
                      color: AppColors.berryColor,
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductsTitle() {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 10.h),
      child: Text(
        LocaleKeys.productsTitle,
        style: getTextStyle().s18.w700.textPrimaryColor,
      ),
    );
  }

  Widget _buildActionRow(BuildContext context, ProductsState state) {
    final cubit = context.read<ProductsCubit>();
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 10.h),
      child: Row(
        children: [
          InkWell(
            onTap: () => setState(() => _showSearchField = !_showSearchField),
            borderRadius: BorderRadius.circular(10.r),
            child: Container(
              width: 44.w,
              height: 44.h,
              decoration: BoxDecoration(
                color: _showSearchField
                    ? AppColors.berryColor.withValues(alpha: 0.08)
                    : AppColors.whiteColor,
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: _showSearchField
                      ? AppColors.berryColor
                      : AppColors.borderColor.withValues(alpha: 0.8),
                  width: 1.w,
                ),
              ),
              child: Icon(
                Icons.search_rounded,
                size: 20.sp,
                color: _showSearchField
                    ? AppColors.berryColor
                    : AppColors.textPrimaryColor,
              ),
            ),
          ),
          10.szW,
          Expanded(
            child: Builder(
              builder: (scaffoldCtx) => InkWell(
                onTap: () => Scaffold.of(scaffoldCtx).openEndDrawer(),
                borderRadius: BorderRadius.circular(10.r),
                child: Container(
                  height: 44.h,
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(
                      color: AppColors.borderColor.withValues(alpha: 0.8),
                      width: 1.w,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.tune_rounded,
                        size: 18.sp,
                        color: AppColors.textPrimaryColor,
                      ),
                      8.szW,
                      Text(
                        LocaleKeys.productsFilter,
                        style: getTextStyle().s13.w600.textPrimaryColor,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          10.szW,
          Expanded(
            child: InkWell(
              onTap: () async {
                final result = await ProductsSortSheet.show(
                  context,
                  current: state.filter.sort,
                );
                if (result != null) cubit.setSort(result);
              },
              borderRadius: BorderRadius.circular(10.r),
              child: Container(
                height: 44.h,
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                decoration: BoxDecoration(
                  color: AppColors.whiteColor,
                  borderRadius: BorderRadius.circular(10.r),
                  border: Border.all(
                    color: AppColors.borderColor.withValues(alpha: 0.8),
                    width: 1.w,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocaleKeys.productsSort,
                      style: getTextStyle().s13.w600.textPrimaryColor,
                    ),
                    Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20.sp,
                      color: AppColors.textSecondaryColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInlineSearchBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 10.h),
      child: Container(
        height: 44.h,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(22.r),
          border: Border.all(
            color: AppColors.borderColor.withValues(alpha: 0.85),
            width: 1.w,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Row(
          children: [
            Icon(
              Icons.search_rounded,
              size: 18.sp,
              color: AppColors.textSecondaryColor,
            ),
            8.szW,
            Expanded(
              child: TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (value) {
                  setState(() {});
                  context.read<ProductsCubit>().onSearchChanged(value);
                },
                textInputAction: TextInputAction.search,
                style: getTextStyle().s13.textPrimaryColor,
                decoration: InputDecoration(
                  hintText: LocaleKeys.homeSearchPlaceholder,
                  hintStyle: getTextStyle().s12.w400.textSecondaryColor,
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            if (_searchController.text.isNotEmpty)
              InkWell(
                onTap: () {
                  _searchController.clear();
                  setState(() {});
                  context.read<ProductsCubit>().onSearchChanged('');
                },
                borderRadius: BorderRadius.circular(16.r),
                child: Icon(
                  Icons.close_rounded,
                  size: 18.sp,
                  color: AppColors.textSecondaryColor,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveFiltersBar(BuildContext context, ProductsState state) {
    final cubit = context.read<ProductsCubit>();
    final chips = <_ActiveChipData>[];

    if (state.filter.categoryId != null) {
      final match = state.categories
          .where((c) => c.id == state.filter.categoryId)
          .firstOrNull;
      if (match != null) {
        chips.add(_ActiveChipData(
          label: match.title,
          onRemove: () =>
              cubit.applyFilter(state.filter.copyWith(clearCategory: true)),
        ));
      }
    }

    if (state.filter.skinTypeId != null) {
      final match = state.skinTypes
          .where((s) => s.id == state.filter.skinTypeId)
          .firstOrNull;
      if (match != null) {
        chips.add(_ActiveChipData(
          label: match.name,
          onRemove: () =>
              cubit.applyFilter(state.filter.copyWith(clearSkinType: true)),
        ));
      }
    }

    if (state.filter.sensitiveOnly) {
      chips.add(_ActiveChipData(
        label: LocaleKeys.productsFilterSensitiveOnly,
        onRemove: () =>
            cubit.applyFilter(state.filter.copyWith(sensitiveOnly: false)),
      ));
    }

    if (state.filter.brandId != null) {
      final match =
          state.brands.where((b) => b.id == state.filter.brandId).firstOrNull;
      if (match != null) {
        chips.add(_ActiveChipData(
          label: match.name,
          onRemove: () =>
              cubit.applyFilter(state.filter.copyWith(clearBrand: true)),
        ));
      }
    }

    if (state.filter.minPrice != null || state.filter.maxPrice != null) {
      final min = state.filter.minPrice;
      final max = state.filter.maxPrice;
      final String priceLabel;
      if (min == null && max == 80) {
        priceLabel = LocaleKeys.productsFilterPriceUnder80;
      } else if (min == 80 && max == 120) {
        priceLabel = LocaleKeys.productsFilterPrice80To120;
      } else if (min == 120 && max == 150) {
        priceLabel = LocaleKeys.productsFilterPrice120To150;
      } else if (min == 150 && max == null) {
        priceLabel = LocaleKeys.productsFilterPriceAbove150;
      } else {
        final fromStr = min?.toStringAsFixed(0) ?? '0';
        final toStr = max?.toStringAsFixed(0) ?? '∞';
        priceLabel = '$fromStr - $toStr';
      }
      chips.add(_ActiveChipData(
        label: priceLabel,
        onRemove: () => cubit.applyFilter(
          state.filter.copyWith(clearMinPrice: true, clearMaxPrice: true),
        ),
      ));
    }

    if (chips.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 12.h),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.surfaceWarmColor,
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            Expanded(
              child: Wrap(
                spacing: 8.w,
                runSpacing: 6.h,
                children: chips.map((chip) {
                  return Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        color: AppColors.borderColor.withValues(alpha: 0.7),
                        width: 1.w,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          chip.label,
                          style: getTextStyle().s12.w500.textPrimaryColor,
                        ),
                        6.szW,
                        InkWell(
                          onTap: chip.onRemove,
                          child: Icon(
                            Icons.cancel_outlined,
                            size: 15.sp,
                            color: AppColors.textSecondaryColor,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
            8.szW,
            GestureDetector(
              onTap: cubit.resetFilter,
              child: Text(
                LocaleKeys.productsClearFilters,
                style: getTextStyle().s12.w600.berryColor.copyWith(
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.berryColor,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid(BuildContext context, ProductsState state) {
    final favoritesCubit = context.read<FavoritesCubit>();
    final productsCubit = context.read<ProductsCubit>();
    final products = state.products;

    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, favState) {
        return NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            final pixels = notification.metrics.pixels;
            final shouldShow = pixels > 300;
            if (shouldShow != _showScrollToTop) {
              setState(() => _showScrollToTop = shouldShow);
            }
            if (pixels >= notification.metrics.maxScrollExtent - 250) {
              productsCubit.loadMoreProducts();
            }
            return false;
          },
          child: Column(
            children: [
              Expanded(
                child: GridView.builder(
                  controller: _scrollController,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
                  physics: const BouncingScrollPhysics(),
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
                      isFavorite: favState.favoriteIds.contains(product.id),
                      onToggleFavorite: () =>
                          favoritesCubit.toggleFavorite(product),
                      onAddToCart: () {},
                    );
                  },
                ),
              ),
              if (state.isLoadingMore)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: SizedBox(
                    width: 22.w,
                    height: 22.w,
                    child: CircularProgressIndicator(
                      color: AppColors.berryColor,
                      strokeWidth: 2.2.w,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLoading() {
    return Center(
      child: CircularProgressIndicator(
        color: AppColors.berryColor,
        strokeWidth: 2.4.w,
      ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Text(
        LocaleKeys.noDataFound,
        style: getTextStyle().s14.w500.textSecondaryColor,
      ),
    );
  }

  Widget _buildError(BuildContext context, ProductsState state) {
    final cubit = context.read<ProductsCubit>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline_rounded,
            size: 40.sp,
            color: AppColors.berryColor,
          ),
          12.szH,
          Text(
            state.errorMessage ?? LocaleKeys.serverError,
            textAlign: TextAlign.center,
            style: getTextStyle().s13.w500.textPrimaryColor,
          ),
          16.szH,
          SizedBox(
            height: 42.h,
            child: ElevatedButton(
              onPressed: cubit.loadProducts,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: AppColors.whiteColor,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Text(
                LocaleKeys.tryAgain,
                style: getTextStyle().whiteColor.s13.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActiveChipData {
  final String label;
  final VoidCallback onRemove;

  const _ActiveChipData({required this.label, required this.onRemove});
}

extension on num {
  SizedBox get szH => SizedBox(height: toDouble().h);
  SizedBox get szW => SizedBox(width: toDouble().w);
}
