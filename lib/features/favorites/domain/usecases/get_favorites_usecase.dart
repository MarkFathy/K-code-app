import 'package:k_code/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetFavoritesUseCase {
  final FavoritesRepository _repository;

  const GetFavoritesUseCase(this._repository);

  Future<Result<List<ProductEntity>, Failure>> call() {
    return _repository.getFavorites();
  }
}