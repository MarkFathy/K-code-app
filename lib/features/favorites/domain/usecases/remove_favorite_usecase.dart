import 'package:k_code/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class RemoveFavoriteUseCase {
  final FavoritesRepository _repository;

  const RemoveFavoriteUseCase(this._repository);

  Future<Result<bool, Failure>> call(int productId) {
    return _repository.removeFavorite(productId);
  }
}