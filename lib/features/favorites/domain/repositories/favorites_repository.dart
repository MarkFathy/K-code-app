import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

abstract class FavoritesRepository {
  Future<Result<List<ProductEntity>, Failure>> getFavorites();

  Future<Result<bool, Failure>> addFavorite(int productId);

  Future<Result<bool, Failure>> removeFavorite(int productId);
}