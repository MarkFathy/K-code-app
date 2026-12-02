import 'package:k_code/features/favorites/data/datasources/favorites_remote_data_source.dart';
import 'package:k_code/features/favorites/domain/repositories/favorites_repository.dart';
import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/src/core/error/exceptions.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesRemoteDataSource remoteDataSource;

  const FavoritesRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Result<List<ProductEntity>, Failure>> getFavorites() async {
    try {
      final response = await remoteDataSource.getFavorites();
      return Success(response.data ?? <ProductEntity>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<bool, Failure>> addFavorite(int productId) async {
    try {
      await remoteDataSource.addFavorite(productId);
      return const Success(true);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<bool, Failure>> removeFavorite(int productId) async {
    try {
      await remoteDataSource.removeFavorite(productId);
      return const Success(true);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }
}