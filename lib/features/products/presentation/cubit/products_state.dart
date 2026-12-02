import 'package:equatable/equatable.dart';
import 'package:k_code/features/auth/domain/entities/skin_type_entity.dart';
import 'package:k_code/features/home/domain/entities/brand_entity.dart';
import 'package:k_code/features/home/domain/entities/category_entity.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';

enum ProductsStatus { initial, loading, loaded, error }

class ProductsState extends Equatable {
  final ProductsStatus status;
  final List<ProductEntity> products;
  final List<BrandEntity> brands;
  final List<CategoryEntity> categories;
  final List<SkinTypeEntity> skinTypes;
  final ProductFilterEntity filter;
  final int currentPage;
  final int lastPage;
  final bool isLoadingMore;
  final String? errorMessage;

  const ProductsState({
    this.status = ProductsStatus.initial,
    this.products = const [],
    this.brands = const [],
    this.categories = const [],
    this.skinTypes = const [],
    this.filter = const ProductFilterEntity(),
    this.currentPage = 1,
    this.lastPage = 1,
    this.isLoadingMore = false,
    this.errorMessage,
  });

  bool get hasMore => currentPage < lastPage;

  ProductsState copyWith({
    ProductsStatus? status,
    List<ProductEntity>? products,
    List<BrandEntity>? brands,
    List<CategoryEntity>? categories,
    List<SkinTypeEntity>? skinTypes,
    ProductFilterEntity? filter,
    int? currentPage,
    int? lastPage,
    bool? isLoadingMore,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ProductsState(
      status: status ?? this.status,
      products: products ?? this.products,
      brands: brands ?? this.brands,
      categories: categories ?? this.categories,
      skinTypes: skinTypes ?? this.skinTypes,
      filter: filter ?? this.filter,
      currentPage: currentPage ?? this.currentPage,
      lastPage: lastPage ?? this.lastPage,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        products,
        brands,
        categories,
        skinTypes,
        filter,
        currentPage,
        lastPage,
        isLoadingMore,
        errorMessage,
      ];
}
