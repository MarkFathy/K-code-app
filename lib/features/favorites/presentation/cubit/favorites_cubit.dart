import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:k_code/features/favorites/domain/usecases/add_favorite_usecase.dart';
import 'package:k_code/features/favorites/domain/usecases/get_favorites_usecase.dart';
import 'package:k_code/features/favorites/domain/usecases/remove_favorite_usecase.dart';
import 'package:k_code/features/favorites/presentation/cubit/favorites_state.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final GetFavoritesUseCase getFavorites;
  final AddFavoriteUseCase addFavorite;
  final RemoveFavoriteUseCase removeFavorite;

  FavoritesCubit({
    required this.getFavorites,
    required this.addFavorite,
    required this.removeFavorite,
  }) : super(const FavoritesState());

  @override
  void emit(FavoritesState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  bool isFavorite(int productId) => state.favoriteIds.contains(productId);

  Future<void> loadFavorites() async {
    if (state.status == FavoritesStatus.loading) return;
    emit(state.copyWith(status: FavoritesStatus.loading, clearError: true));

    final result = await getFavorites();
    result.when(
      (products) {
        emit(state.copyWith(
          status: FavoritesStatus.loaded,
          products: products,
          favoriteIds: products.map((e) => e.id).toSet(),
          clearError: true,
        ));
      },
      (failure) {
        emit(state.copyWith(
          status: FavoritesStatus.error,
          errorMessage: failure.serverException.message,
        ));
      },
    );
  }

  Future<void> toggleFavorite(ProductEntity product) async {
    final previousProducts = state.products;
    final previousIds = state.favoriteIds;
    final isFav = previousIds.contains(product.id);

    final updatedIds = Set<int>.from(previousIds);
    final updatedProducts = List<ProductEntity>.from(previousProducts);
    if (isFav) {
      updatedIds.remove(product.id);
      updatedProducts.removeWhere((p) => p.id == product.id);
    } else {
      updatedIds.add(product.id);
      updatedProducts.add(product);
    }

    emit(state.copyWith(
      status: FavoritesStatus.loaded,
      products: updatedProducts,
      favoriteIds: updatedIds,
      clearError: true,
    ));

    final result =
        isFav ? await removeFavorite(product.id) : await addFavorite(product.id);
    result.when(
      (_) {},
      (failure) {
        emit(state.copyWith(
          products: previousProducts,
          favoriteIds: previousIds,
          errorMessage: failure.serverException.message,
        ));
      },
    );
  }
}