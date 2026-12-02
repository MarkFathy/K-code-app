import 'package:equatable/equatable.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';

class PaginatedProductsEntity extends Equatable {
  final List<ProductEntity> products;
  final int currentPage;
  final int lastPage;

  const PaginatedProductsEntity({
    required this.products,
    this.currentPage = 1,
    this.lastPage = 1,
  });

  bool get hasMore => currentPage < lastPage;

  @override
  List<Object?> get props => [products, currentPage, lastPage];
}
