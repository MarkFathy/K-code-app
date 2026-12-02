import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';
import 'package:k_code/features/products/domain/usecases/get_product_details_usecase.dart';
import 'package:k_code/features/products/domain/usecases/get_products_usecase.dart';
import 'package:k_code/features/products/presentation/cubit/product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final GetProductDetailsUseCase getProductDetails;
  final GetProductsUseCase getProducts;

  ProductDetailsCubit({
    required this.getProductDetails,
    required this.getProducts,
  }) : super(const ProductDetailsState());

  @override
  void emit(ProductDetailsState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> loadProduct(int productId) async {
    emit(state.copyWith(
      status: ProductDetailsStatus.loading,
      quantity: 1,
      clearError: true,
    ));

    final result = await getProductDetails(productId);
    await result.when(
      (details) async {
        emit(state.copyWith(
          status: ProductDetailsStatus.loaded,
          details: details,
          clearError: true,
        ));
        await _loadSimilar(
          categoryId: details.categoryId,
          excludeProductId: details.id,
        );
      },
      (failure) async {
        emit(state.copyWith(
          status: ProductDetailsStatus.error,
          errorMessage: failure.serverException.message,
        ));
      },
    );
  }

  Future<void> _loadSimilar({
    required int? categoryId,
    required int excludeProductId,
  }) async {
    final result = await getProducts(
      ProductFilterEntity(categoryId: categoryId),
      page: 1,
    );
    result.when(
      (pageData) {
        final filtered = pageData.products
            .where((p) => p.id != excludeProductId)
            .take(8)
            .toList();
        emit(state.copyWith(similarProducts: filtered));
      },
      (_) {},
    );
  }

  void incrementQuantity() {
    final maxStock = state.details?.stock ?? 99;
    if (state.quantity < (maxStock > 0 ? maxStock : 99)) {
      emit(state.copyWith(quantity: state.quantity + 1));
    }
  }

  void decrementQuantity() {
    if (state.quantity > 1) {
      emit(state.copyWith(quantity: state.quantity - 1));
    }
  }
}
