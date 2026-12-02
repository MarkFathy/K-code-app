import 'package:equatable/equatable.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/products/domain/entities/product_details_entity.dart';

enum ProductDetailsStatus { initial, loading, loaded, error }

class ProductDetailsState extends Equatable {
  final ProductDetailsStatus status;
  final ProductDetailsEntity? details;
  final List<ProductEntity> similarProducts;
  final int quantity;
  final String? errorMessage;

  const ProductDetailsState({
    this.status = ProductDetailsStatus.initial,
    this.details,
    this.similarProducts = const [],
    this.quantity = 1,
    this.errorMessage,
  });

  ProductDetailsState copyWith({
    ProductDetailsStatus? status,
    ProductDetailsEntity? details,
    List<ProductEntity>? similarProducts,
    int? quantity,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ProductDetailsState(
      status: status ?? this.status,
      details: details ?? this.details,
      similarProducts: similarProducts ?? this.similarProducts,
      quantity: quantity ?? this.quantity,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }

  @override
  List<Object?> get props => [
        status,
        details,
        similarProducts,
        quantity,
        errorMessage,
      ];
}
