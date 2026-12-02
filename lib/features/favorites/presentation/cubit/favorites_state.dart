import 'package:equatable/equatable.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';

enum FavoritesStatus { initial, loading, loaded, error }

class FavoritesState extends Equatable {
  final FavoritesStatus status;
  final List<ProductEntity> products;
  final Set<int> favoriteIds;
  final String? errorMessage;

  const FavoritesState({
    this.status = FavoritesStatus.initial,
    this.products = const [],
    this.favoriteIds = const {},
    this.errorMessage,
  });

  FavoritesState copyWith({
    FavoritesStatus? status,
    List<ProductEntity>? products,
    Set<int>? favoriteIds,
    String? errorMessage,
    bool clearError = false,
  }) {
    return FavoritesState(
      status: status ?? this.status,
      products: products ?? this.products,
      favoriteIds: favoriteIds ?? this.favoriteIds,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [status, products, favoriteIds, errorMessage];
}