import 'package:k_code/features/products/domain/entities/product_details_entity.dart';
import 'package:k_code/features/products/domain/repositories/products_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetProductDetailsUseCase {
  final ProductsRepository _repository;

  const GetProductDetailsUseCase(this._repository);

  Future<Result<ProductDetailsEntity, Failure>> call(int productId) {
    return _repository.getProductDetails(productId);
  }
}
