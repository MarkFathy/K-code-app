import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_cubit.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_state.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/home/presentation/widgets/home_product_card_widget.dart';
import 'package:k_code/features/products/domain/entities/product_details_entity.dart';
import 'package:k_code/features/products/presentation/cubit/product_details_cubit.dart';
import 'package:k_code/features/products/presentation/cubit/product_details_state.dart';
import 'package:k_code/src/config/language/locale_keys.dart';
import 'package:k_code/src/config/res/color_manager.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/config/res/font_manager.dart';
import 'package:k_code/src/config/res/text_style_extensions.dart';
import 'package:k_code/src/core/navigation/navigator.dart';
import 'package:k_code/src/core/widgets/app_scaffold.dart';
import 'package:k_code/src/core/widgets/app_shimmer.dart';
import 'package:k_code/src/core/widgets/buttons/scroll_to_top_button.dart';
import 'package:k_code/src/core/widgets/custom_messages.dart';

class ProductDetailsView extends StatefulWidget {
  final int productId;

  const ProductDetailsView({super.key, required this.productId});

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  late final ScrollController _scrollController;
  late final PageController _pageController;
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: sl.get<FavoritesCubit>(),
      child: BlocProvider(
        create: (_) => sl<ProductDetailsCubit>()..loadProduct(widget.productId),
        child: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
          builder: (context, state) {
            return AppScaffold(
              backgroundColor: AppColors.canvasColor,
              safeTop: true,
              floatingActionButton:
                  ScrollToTopButton(controller: _scrollController),
              bottomNavigationBar: state.details != null
                  ? _buildBottomBar(context, state)
                  : null,
              body: switch (state.status) {
                ProductDetailsStatus.initial ||
                ProductDetailsStatus.loading =>
                  _buildLoading(),
                ProductDetailsStatus.error => _buildError(context, state),
                ProductDetailsStatus.loaded => state.details == null
                    ? _buildError(context, state)
                    : _buildContent(context, state),
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, ProductDetailsState state) {
    final d = state.details!;
    return SingleChildScrollView(
      controller: _scrollController,
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildTopBar(context, d),
          _buildImageGallery(d),
          Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildBrandAndCategory(d),
                8.szH,
                Text(
                  d.name,
                  style: getTextStyle().s18.w700.textPrimaryColor,
                ),
                if (d.role.isNotEmpty) ...[
                  4.szH,
                  Text(
                    d.role,
                    style: getTextStyle().s12.w500.berryColor,
                  ),
                ],
                10.szH,
                _buildRatingAndStockRow(d),
                12.szH,
                _buildPriceRow(d),
                if (d.shortDescription.isNotEmpty) ...[
                  12.szH,
                  Text(
                    d.shortDescription,
                    style: getTextStyle().s13.w400.textSecondaryColor,
                  ),
                ],
                if (d.sensitiveStatus.isNotEmpty) ...[
                  12.szH,
                  _buildSensitiveBadge(d),
                ],
                if (d.whyKcode.isNotEmpty) ...[
                  16.szH,
                  _buildWhyKcodeCard(d),
                ],
                if (d.skinTypes.isNotEmpty) ...[
                  16.szH,
                  _buildTagSection(
                    LocaleKeys.pdpSuitableForSkin,
                    d.skinTypes,
                  ),
                ],
                if (d.concerns.isNotEmpty) ...[
                  14.szH,
                  _buildTagSection(
                    LocaleKeys.pdpConcerns,
                    d.concerns,
                    isBerryTint: true,
                  ),
                ],
                if (d.keyBenefits.isNotEmpty) ...[
                  18.szH,
                  _buildKeyBenefits(d),
                ],
                if (d.trustBadges.isNotEmpty) ...[
                  18.szH,
                  _buildTrustBadges(d),
                ],
                18.szH,
                _buildAccordions(d),
                if (d.complementaryRoutine.isNotEmpty) ...[
                  22.szH,
                  _buildComplementaryRoutine(d),
                ],
                if (state.similarProducts.isNotEmpty) ...[
                  24.szH,
                  _buildSimilarProducts(context, state.similarProducts),
                ],
                20.szH,
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _openImageGallery(
    BuildContext context,
    List<String> images,
    int initialIndex,
  ) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.92),
      builder: (_) => _FullScreenImageGallery(
        images: images,
        initialIndex: initialIndex,
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, ProductDetailsEntity d) {
    final favoritesCubit = context.read<FavoritesCubit>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Go.back(),
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 20.sp,
              color: AppColors.textPrimaryColor,
            ),
          ),
          BlocBuilder<FavoritesCubit, FavoritesState>(
            builder: (context, favState) {
              final isFav = favState.favoriteIds.contains(d.id) || d.isFavorite;
              return IconButton(
                onPressed: () => favoritesCubit.toggleFavorite(
                  d.toProductEntity(),
                ),
                icon: Icon(
                  isFav
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: 22.sp,
                  color: isFav
                      ? AppColors.berryColor
                      : AppColors.textPrimaryColor,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildImageGallery(ProductDetailsEntity d) {
    final images = d.images;
    if (images.isEmpty) {
      return Container(
        height: 280.h,
        margin: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(18.r),
        ),
        child: Icon(
          Icons.image_outlined,
          size: 48.sp,
          color: AppColors.borderColor,
        ),
      );
    }

    return Column(
      children: [
        Container(
          height: 300.h,
          margin: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(
              color: AppColors.borderColor.withValues(alpha: 0.5),
              width: 1.w,
            ),
          ),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18.r),
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: images.length,
                  onPageChanged: (idx) =>
                      setState(() => _currentImageIndex = idx),
                  itemBuilder: (_, index) => GestureDetector(
                    onTap: () => _openImageGallery(context, images, index),
                    child: CachedNetworkImage(
                      imageUrl: images[index],
                      fit: BoxFit.contain,
                      placeholder: (_, _) => Container(
                        color: AppColors.surfaceWarmColor,
                      ),
                      errorWidget: (_, _, _) => Icon(
                        Icons.broken_image_outlined,
                        size: 36.sp,
                        color: AppColors.borderColor,
                      ),
                    ),
                  ),
                ),
              ),
              if (d.discountTag != null)
                PositionedDirectional(
                  top: 12.h,
                  start: 12.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.berryColor,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Text(
                      d.discountTag!,
                      style: getTextStyle().whiteColor.s12.w700,
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (images.length > 1) ...[
          10.szH,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              images.length,
              (i) => Container(
                width: _currentImageIndex == i ? 18.w : 7.w,
                height: 7.w,
                margin: EdgeInsets.symmetric(horizontal: 3.w),
                decoration: BoxDecoration(
                  color: _currentImageIndex == i
                      ? AppColors.berryColor
                      : AppColors.borderColor,
                  borderRadius: BorderRadius.circular(4.r),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildBrandAndCategory(ProductDetailsEntity d) {
    return Row(
      children: [
        if (d.brandName.isNotEmpty)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.berryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              d.brandName,
              style: getTextStyle().s12.w700.berryColor,
            ),
          ),
        if (d.categoryName.isNotEmpty) ...[
          8.szW,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.surfaceWarmColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Text(
              d.subCategoryName.isNotEmpty
                  ? '${d.categoryName} · ${d.subCategoryName}'
                  : d.categoryName,
              style: getTextStyle().s11.w500.textSecondaryColor,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildRatingAndStockRow(ProductDetailsEntity d) {
    final inStock = d.stock > 0;
    return Wrap(
      spacing: 12.w,
      runSpacing: 6.h,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.star_rounded,
              size: 18.sp,
              color: const Color(0xFFE5A024),
            ),
            4.szW,
            Text(
              '${d.rating.toStringAsFixed(1)} (${d.reviewsCount})',
              style: getTextStyle().s12.w600.textPrimaryColor,
            ),
          ],
        ),
        if (d.salesCount > 0)
          Text(
            LocaleKeys.pdpSoldCount(d.salesCount),
            style: getTextStyle().s12.w500.textSecondaryColor,
          ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 3.h),
          decoration: BoxDecoration(
            color: (inStock ? Colors.green : Colors.red).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Text(
            inStock ? LocaleKeys.pdpInStock : LocaleKeys.pdpOutOfStock,
            style: getTextStyle().s11.w600.copyWith(
                  color: inStock ? Colors.green.shade700 : Colors.red.shade700,
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriceRow(ProductDetailsEntity d) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '${d.price.toStringAsFixed(2)} ${LocaleKeys.currencyOmr}',
          style: getTextStyle().s20.w700.berryColor,
        ),
        if (d.oldPrice != null) ...[
          10.szW,
          Text(
            '${d.oldPrice!.toStringAsFixed(2)} ${LocaleKeys.currencyOmr}',
            style: getTextStyle().s13.w400.textSecondaryColor.copyWith(
                  decoration: TextDecoration.lineThrough,
                ),
          ),
        ],
      ],
    );
  }

  Widget _buildSensitiveBadge(ProductDetailsEntity d) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: (d.sensitiveEligible ? Colors.green : AppColors.berryColor)
              .withValues(alpha: 0.35),
          width: 1.w,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            d.sensitiveEligible
                ? Icons.verified_user_outlined
                : Icons.info_outline_rounded,
            size: 18.sp,
            color: d.sensitiveEligible
                ? Colors.green.shade700
                : AppColors.berryColor,
          ),
          8.szW,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  d.sensitiveStatus,
                  style: getTextStyle().s12.w700.textPrimaryColor,
                ),
                if (d.sensitiveGuidance.isNotEmpty) ...[
                  4.szH,
                  Text(
                    d.sensitiveGuidance,
                    style: getTextStyle().s11.w400.textSecondaryColor,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhyKcodeCard(ProductDetailsEntity d) {
    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.surfaceWarmColor,
        borderRadius: BorderRadius.circular(14.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocaleKeys.pdpWhyKcode,
            style: getTextStyle().s14.w700.textPrimaryColor,
          ),
          6.szH,
          Text(
            d.whyKcode,
            style: getTextStyle().s12.w400.textPrimaryColor,
          ),
          if (d.actives.isNotEmpty) ...[
            8.szH,
            Text(
              d.actives,
              style: getTextStyle().s11.w600.berryColor,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTagSection(
    String title,
    List<String> tags, {
    bool isBerryTint = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: getTextStyle().s14.w700.textPrimaryColor,
        ),
        8.szH,
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: tags
              .map(
                (t) => Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: isBerryTint
                        ? AppColors.berryColor.withValues(alpha: 0.08)
                        : AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(20.r),
                    border: Border.all(
                      color: isBerryTint
                          ? AppColors.berryColor.withValues(alpha: 0.35)
                          : AppColors.borderColor.withValues(alpha: 0.7),
                      width: 1.w,
                    ),
                  ),
                  child: Text(
                    t,
                    style: getTextStyle().s12.w500.copyWith(
                          color: isBerryTint
                              ? AppColors.berryColor
                              : AppColors.textPrimaryColor,
                        ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildKeyBenefits(ProductDetailsEntity d) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.pdpKeyBenefits,
          style: getTextStyle().s15.w700.textPrimaryColor,
        ),
        10.szH,
        ...d.keyBenefits.map(
          (b) => Container(
            margin: EdgeInsets.only(bottom: 10.h),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: AppColors.whiteColor,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColors.borderColor.withValues(alpha: 0.6),
                width: 1.w,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (b.title.isNotEmpty)
                  Text(
                    b.title,
                    style: getTextStyle().s13.w700.textPrimaryColor,
                  ),
                if (b.text.isNotEmpty) ...[
                  4.szH,
                  Text(
                    b.text,
                    style: getTextStyle().s12.w400.textSecondaryColor,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTrustBadges(ProductDetailsEntity d) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: d.trustBadges.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
        childAspectRatio: 1.55,
      ),
      itemBuilder: (_, index) {
        final badge = d.trustBadges[index];
        return Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
              color: AppColors.borderColor.withValues(alpha: 0.6),
              width: 1.w,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    _iconForBadge(badge.icon),
                    size: 16.sp,
                    color: AppColors.berryColor,
                  ),
                  6.szW,
                  Expanded(
                    child: Text(
                      badge.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: getTextStyle().s12.w700.textPrimaryColor,
                    ),
                  ),
                ],
              ),
              6.szH,
              Expanded(
                child: Text(
                  badge.text,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: getTextStyle().s10.w400.textSecondaryColor,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  IconData _iconForBadge(String icon) => switch (icon) {
        'shield' => Icons.verified_outlined,
        'truck' => Icons.local_shipping_outlined,
        'card' => Icons.credit_card_outlined,
        'return' => Icons.assignment_return_outlined,
        _ => Icons.check_circle_outline_rounded,
      };

  Widget _buildAccordions(ProductDetailsEntity d) {
    return Column(
      children: [
        if (d.howToUse.isNotEmpty)
          _buildAccordionCard(
            title: LocaleKeys.pdpHowToUse,
            initiallyExpanded: true,
            child: Text(
              d.howToUse,
              style: getTextStyle().s12.w400.textSecondaryColor,
            ),
          ),
        if (d.ingredients.isNotEmpty)
          _buildAccordionCard(
            title: LocaleKeys.pdpIngredients,
            child: Text(
              d.ingredients,
              style: getTextStyle().s12.w400.textSecondaryColor,
            ),
          ),
        _buildAccordionCard(
          title: LocaleKeys.pdpSpecifications,
          child: Column(
            children: [
              if (d.sku.isNotEmpty) _specRow(LocaleKeys.pdpSku, d.sku),
              if (d.barcode.isNotEmpty)
                _specRow(LocaleKeys.pdpBarcode, d.barcode),
              if (d.size.isNotEmpty) _specRow(LocaleKeys.pdpSize, d.size),
              if (d.texture.isNotEmpty)
                _specRow(LocaleKeys.pdpTexture, d.texture),
              if (d.fragrance.isNotEmpty)
                _specRow(LocaleKeys.pdpFragrance, d.fragrance),
              if (d.countryOfOrigin.isNotEmpty)
                _specRow(LocaleKeys.pdpOrigin, d.countryOfOrigin),
            ],
          ),
        ),
        if (d.faqs.isNotEmpty)
          _buildAccordionCard(
            title: LocaleKeys.pdpFaqs,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: d.faqs
                  .map(
                    (f) => Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            f.question,
                            style: getTextStyle().s12.w700.textPrimaryColor,
                          ),
                          4.szH,
                          Text(
                            f.answer,
                            style: getTextStyle().s12.w400.textSecondaryColor,
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        _buildAccordionCard(
          title: '${LocaleKeys.pdpReviews} (${d.reviewsCount})',
          child: d.reviews.isEmpty
              ? Text(
                  LocaleKeys.pdpNoReviewsYet,
                  style: getTextStyle().s12.w400.textSecondaryColor,
                )
              : Column(
                  children: d.reviews
                      .map(
                        (r) => Padding(
                          padding: EdgeInsets.only(bottom: 10.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    r.userName,
                                    style:
                                        getTextStyle().s12.w700.textPrimaryColor,
                                  ),
                                  Text(
                                    '★ ${r.rating.toStringAsFixed(1)}',
                                    style: getTextStyle().s11.w600.berryColor,
                                  ),
                                ],
                              ),
                              if (r.comment.isNotEmpty) ...[
                                4.szH,
                                Text(
                                  r.comment,
                                  style: getTextStyle()
                                      .s12
                                      .w400
                                      .textSecondaryColor,
                                ),
                              ],
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
        ),
      ],
    );
  }

  Widget _specRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: getTextStyle().s12.w500.textSecondaryColor),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: getTextStyle().s12.w600.textPrimaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccordionCard({
    required String title,
    required Widget child,
    bool initiallyExpanded = false,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.borderColor.withValues(alpha: 0.6),
          width: 1.w,
        ),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          tilePadding: EdgeInsets.symmetric(horizontal: 14.w),
          childrenPadding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 14.h),
          title: Text(
            title,
            style: getTextStyle().s13.w700.textPrimaryColor,
          ),
          children: [Align(alignment: AlignmentDirectional.centerStart, child: child)],
        ),
      ),
    );
  }

  Widget _buildComplementaryRoutine(ProductDetailsEntity d) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.pdpComplementaryRoutine,
          style: getTextStyle().s16.w700.textPrimaryColor,
        ),
        12.szH,
        SizedBox(
          height: 185.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: d.complementaryRoutine.length,
            separatorBuilder: (_, _) => 10.szW,
            itemBuilder: (_, index) {
              final item = d.complementaryRoutine[index];
              return InkWell(
                onTap: () => Go.to(ProductDetailsView(productId: item.id)),
                borderRadius: BorderRadius.circular(12.r),
                child: Container(
                  width: 150.w,
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(12.r),
                    border: Border.all(
                      color: AppColors.borderColor.withValues(alpha: 0.6),
                      width: 1.w,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Center(
                          child: CachedNetworkImage(
                            imageUrl: item.imageUrl,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                      6.szH,
                      Text(
                        item.category,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: getTextStyle().s10.w700.berryColor,
                      ),
                      2.szH,
                      Text(
                        item.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: getTextStyle().s11.w600.textPrimaryColor,
                      ),
                      4.szH,
                      Text(
                        '${item.price.toStringAsFixed(2)} ${LocaleKeys.currencyOmr}',
                        style: getTextStyle().s11.w700.textPrimaryColor,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSimilarProducts(
    BuildContext context,
    List<ProductEntity> products,
  ) {
    final favoritesCubit = context.read<FavoritesCubit>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleKeys.pdpSimilarProducts,
          style: getTextStyle().s16.w700.textPrimaryColor,
        ),
        12.szH,
        BlocBuilder<FavoritesCubit, FavoritesState>(
          builder: (context, favState) {
            return SizedBox(
              height: 310.h,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: products.length,
                separatorBuilder: (_, _) => 12.szW,
                itemBuilder: (_, index) {
                  final product = products[index];
                  return SizedBox(
                    width: 165.w,
                    child: InkWell(
                      onTap: () =>
                          Go.to(ProductDetailsView(productId: product.id)),
                      borderRadius: BorderRadius.circular(14.r),
                      child: HomeProductCardWidget(
                        product: product,
                        isFavorite: favState.favoriteIds.contains(product.id),
                        onToggleFavorite: () =>
                            favoritesCubit.toggleFavorite(product),
                        onAddToCart: () {},
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBottomBar(BuildContext context, ProductDetailsState state) {
    final cubit = context.read<ProductDetailsCubit>();
    final d = state.details!;
    final inStock = d.stock > 0;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        border: Border(
          top: BorderSide(
            color: AppColors.borderColor.withValues(alpha: 0.6),
            width: 1.h,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            height: 44.h,
            decoration: BoxDecoration(
              color: AppColors.surfaceWarmColor,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: cubit.decrementQuantity,
                  icon: Icon(Icons.remove_rounded, size: 18.sp),
                ),
                Text(
                  '${state.quantity}',
                  style: getTextStyle().s14.w700.textPrimaryColor,
                ),
                IconButton(
                  onPressed: cubit.incrementQuantity,
                  icon: Icon(Icons.add_rounded, size: 18.sp),
                ),
              ],
            ),
          ),
          12.szW,
          Expanded(
            child: SizedBox(
              height: 44.h,
              child: ElevatedButton.icon(
                onPressed: inStock
                    ? () {
                        MessageUtils.showSnackBar(
                          '${d.name} (${state.quantity}) — ${LocaleKeys.pdpAddedToCart}',
                          textColor: AppColors.whiteColor,
                          backgroundColor: AppColors.berryColor,
                        );
                      }
                    : null,
                icon: Icon(Icons.shopping_bag_outlined, size: 18.sp),
                label: Text(
                  '${LocaleKeys.pdpAddToCart} · ${(d.price * state.quantity).toStringAsFixed(2)} ${LocaleKeys.currencyOmr}',
                  style: getTextStyle().whiteColor.s13.w700,
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.whiteColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoading() {
    return AppShimmer.productDetails();
  }

  Widget _buildError(BuildContext context, ProductDetailsState state) {
    final cubit = context.read<ProductDetailsCubit>();
    return Center(
      child: Padding(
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
            ElevatedButton(
              onPressed: () => cubit.loadProduct(widget.productId),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: AppColors.whiteColor,
              ),
              child: Text(LocaleKeys.tryAgain),
            ),
          ],
        ),
      ),
    );
  }
}

class _FullScreenImageGallery extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const _FullScreenImageGallery({
    required this.images,
    required this.initialIndex,
  });

  @override
  State<_FullScreenImageGallery> createState() =>
      _FullScreenImageGalleryState();
}

class _FullScreenImageGalleryState extends State<_FullScreenImageGallery> {
  late final PageController _controller;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _controller = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: Colors.transparent,
      child: SafeArea(
        child: Stack(
          children: [
            PageView.builder(
              controller: _controller,
              itemCount: widget.images.length,
              onPageChanged: (idx) => setState(() => _currentIndex = idx),
              itemBuilder: (_, index) => InteractiveViewer(
                minScale: 1.0,
                maxScale: 4.0,
                child: Center(
                  child: CachedNetworkImage(
                    imageUrl: widget.images[index],
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            PositionedDirectional(
              top: 12.h,
              end: 12.w,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.5),
                ),
                icon: const Icon(Icons.close_rounded, color: Colors.white),
              ),
            ),
            if (widget.images.length > 1)
              Positioned(
                bottom: 20.h,
                left: 0,
                right: 0,
                child: Column(
                  children: [
                    Text(
                      '${_currentIndex + 1} / ${widget.images.length}',
                      style: getTextStyle().whiteColor.s13.w600,
                    ),
                    10.szH,
                    SizedBox(
                      height: 56.w,
                      child: ListView.separated(
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        itemCount: widget.images.length,
                        separatorBuilder: (_, _) => 8.szW,
                        itemBuilder: (_, index) {
                          final isSelected = index == _currentIndex;
                          return GestureDetector(
                            onTap: () => _controller.animateToPage(
                              index,
                              duration: const Duration(milliseconds: 250),
                              curve: Curves.easeOut,
                            ),
                            child: Container(
                              width: 56.w,
                              height: 56.w,
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.berryColor
                                      : Colors.white.withValues(alpha: 0.4),
                                  width: isSelected ? 2.w : 1.w,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(6.r),
                                child: CachedNetworkImage(
                                  imageUrl: widget.images[index],
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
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
