import 'package:k_code/features/products/domain/entities/paginated_products_entity.dart';
import 'package:k_code/features/products/domain/entities/product_details_entity.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

abstract class ProductsRepository {
  Future<Result<PaginatedProductsEntity, Failure>> getProducts(
    ProductFilterEntity filter, {
    int page = 1,
  });

  Future<Result<ProductDetailsEntity, Failure>> getProductDetails(
    int productId,
  );
}
