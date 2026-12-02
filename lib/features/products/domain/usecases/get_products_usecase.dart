import 'package:k_code/features/products/domain/entities/paginated_products_entity.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';
import 'package:k_code/features/products/domain/repositories/products_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetProductsUseCase {
  final ProductsRepository _repository;

  const GetProductsUseCase(this._repository);

  Future<Result<PaginatedProductsEntity, Failure>> call(
    ProductFilterEntity filter, {
    int page = 1,
  }) {
    return _repository.getProducts(filter, page: page);
  }
}
