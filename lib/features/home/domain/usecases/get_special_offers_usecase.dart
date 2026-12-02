import 'package:k_code/features/home/domain/entities/product_entity.dart';
import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetSpecialOffersUseCase {
  final HomeRepository _repository;

  const GetSpecialOffersUseCase(this._repository);

  Future<Result<List<ProductEntity>, Failure>> call() {
    return _repository.getSpecialOffers();
  }
}