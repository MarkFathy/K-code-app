import 'package:k_code/features/products/data/datasources/products_remote_data_source.dart';
import 'package:k_code/features/products/domain/entities/paginated_products_entity.dart';
import 'package:k_code/features/products/domain/entities/product_details_entity.dart';
import 'package:k_code/features/products/domain/entities/product_filter_entity.dart';
import 'package:k_code/features/products/domain/repositories/products_repository.dart';
import 'package:k_code/src/core/error/exceptions.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  final ProductsRemoteDataSource remoteDataSource;

  const ProductsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<PaginatedProductsEntity, Failure>> getProducts(
    ProductFilterEntity filter, {
    int page = 1,
  }) async {
    try {
      final response = await remoteDataSource.getProducts(filter, page: page);
      return Success(
        response.data ??
            const PaginatedProductsEntity(
              products: [],
              currentPage: 1,
              lastPage: 1,
            ),
      );
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<ProductDetailsEntity, Failure>> getProductDetails(
    int productId,
  ) async {
    try {
      final response = await remoteDataSource.getProductDetails(productId);
      final details = response.data;
      if (details == null) {
        return Error(
          Failure(ServerException(404, false, response.message ?? '', null, null)),
        );
      }
      return Success(details);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }
}
