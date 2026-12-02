import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/home/domain/usecases/get_categories_usecase.dart';
import 'package:k_code/features/home/domain/usecases/get_top_brands_usecase.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';
import 'package:k_code/features/products/domain/usecases/get_products_usecase.dart';
import 'package:k_code/features/products/presentation/cubit/products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final GetProductsUseCase getProducts;
  final GetTopBrandsUseCase getBrands;
  final GetCategoriesUseCase getCategories;
  final AuthRepository authRepository;

  Timer? _debounce;

  ProductsCubit({
    required this.getProducts,
    required this.getBrands,
    required this.getCategories,
    required this.authRepository,
  }) : super(const ProductsState()) {
    _loadFilterOptions();
    loadProducts();
  }

  @override
  void emit(ProductsState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }

  Future<void> _loadFilterOptions() async {
    await Future.wait([
      loadBrands(),
      loadCategories(),
      loadSkinTypes(),
    ]);
  }

  Future<void> loadBrands() async {
    final result = await getBrands();
    result.when(
      (brands) => emit(state.copyWith(brands: brands)),
      (_) {},
    );
  }

  Future<void> loadCategories() async {
    final result = await getCategories();
    result.when(
      (categories) => emit(state.copyWith(categories: categories)),
      (_) {},
    );
  }

  Future<void> loadSkinTypes() async {
    final result = await authRepository.getSkinTypes();
    result.when(
      (skinTypes) => emit(state.copyWith(skinTypes: skinTypes)),
      (_) {},
    );
  }

  Future<void> loadProducts() async {
    emit(state.copyWith(
      status: ProductsStatus.loading,
      currentPage: 1,
      lastPage: 1,
      isLoadingMore: false,
      clearError: true,
    ));

    final result = await getProducts(state.filter, page: 1);
    result.when(
      (pageData) {
        emit(state.copyWith(
          status: ProductsStatus.loaded,
          products: _applyClientSort(pageData.products, state.filter.sort),
          currentPage: pageData.currentPage,
          lastPage: pageData.lastPage,
          isLoadingMore: false,
          clearError: true,
        ));
      },
      (failure) {
        emit(state.copyWith(
          status: ProductsStatus.error,
          isLoadingMore: false,
          errorMessage: failure.serverException.message,
        ));
      },
    );
  }

  Future<void> loadMoreProducts() async {
    if (state.isLoadingMore ||
        !state.hasMore ||
        state.status == ProductsStatus.loading) {
      return;
    }

    emit(state.copyWith(isLoadingMore: true));

    final nextPage = state.currentPage + 1;
    final result = await getProducts(state.filter, page: nextPage);
    result.when(
      (pageData) {
        final combined = [...state.products, ...pageData.products];
        emit(state.copyWith(
          status: ProductsStatus.loaded,
          products: _applyClientSort(combined, state.filter.sort),
          currentPage: pageData.currentPage,
          lastPage: pageData.lastPage,
          isLoadingMore: false,
        ));
      },
      (_) {
        emit(state.copyWith(isLoadingMore: false));
      },
    );
  }

  List<ProductEntity> _applyClientSort(
    List<ProductEntity> items,
    ProductSort sort,
  ) {
    if (sort == ProductSort.priceLow) {
      return [...items]..sort((a, b) => a.price.compareTo(b.price));
    }
    if (sort == ProductSort.priceHigh) {
      return [...items]..sort((a, b) => b.price.compareTo(a.price));
    }
    return items;
  }

  void selectCategory(int? categoryId) {
    final isSame = state.filter.categoryId == categoryId;
    final updated = (categoryId == null || isSame)
        ? state.filter.copyWith(clearCategory: true)
        : state.filter.copyWith(categoryId: categoryId);
    applyFilter(updated);
  }

  void applyFilter(ProductFilterEntity filter) {
    emit(state.copyWith(filter: filter, clearError: true));
    loadProducts();
  }

  void onSearchChanged(String query) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      applyFilter(state.filter.copyWith(searchQuery: query));
    });
  }

  void setSort(ProductSort sort) {
    applyFilter(state.filter.copyWith(sort: sort));
  }

  void resetFilter() {
    emit(state.copyWith(
      filter: ProductFilterEntity(
        searchQuery: state.filter.searchQuery,
        sort: state.filter.sort,
      ),
      clearError: true,
    ));
    loadProducts();
  }
}
