import 'package:equatable/equatable.dart';

enum ProductSort { newest, priceLow, priceHigh, topRated }

class ProductFilterEntity extends Equatable {
  final String searchQuery;
  final double? minPrice;
  final double? maxPrice;
  final double minRating;
  final int? brandId;
  final int? categoryId;
  final int? skinTypeId;
  final bool sensitiveOnly;
  final ProductSort sort;

  const ProductFilterEntity({
    this.searchQuery = '',
    this.minPrice,
    this.maxPrice,
    this.minRating = 0,
    this.brandId,
    this.categoryId,
    this.skinTypeId,
    this.sensitiveOnly = false,
    this.sort = ProductSort.newest,
  });

  bool get hasActiveFilters =>
      minPrice != null ||
      maxPrice != null ||
      minRating > 0 ||
      brandId != null ||
      categoryId != null ||
      skinTypeId != null ||
      sensitiveOnly;

  ProductFilterEntity copyWith({
    String? searchQuery,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    int? brandId,
    int? categoryId,
    int? skinTypeId,
    bool? sensitiveOnly,
    ProductSort? sort,
    bool clearMinPrice = false,
    bool clearMaxPrice = false,
    bool clearBrand = false,
    bool clearCategory = false,
    bool clearSkinType = false,
  }) {
    return ProductFilterEntity(
      searchQuery: searchQuery ?? this.searchQuery,
      minPrice: clearMinPrice ? null : (minPrice ?? this.minPrice),
      maxPrice: clearMaxPrice ? null : (maxPrice ?? this.maxPrice),
      minRating: minRating ?? this.minRating,
      brandId: clearBrand ? null : (brandId ?? this.brandId),
      categoryId: clearCategory ? null : (categoryId ?? this.categoryId),
      skinTypeId: clearSkinType ? null : (skinTypeId ?? this.skinTypeId),
      sensitiveOnly: sensitiveOnly ?? this.sensitiveOnly,
      sort: sort ?? this.sort,
    );
  }

  @override
  List<Object?> get props => [
        searchQuery,
        minPrice,
        maxPrice,
        minRating,
        brandId,
        categoryId,
        skinTypeId,
        sensitiveOnly,
        sort,
      ];
}
