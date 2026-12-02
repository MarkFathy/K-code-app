import 'package:k_code/features/home/domain/entities/brand_entity.dart';
import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetTopBrandsUseCase {
  final HomeRepository _repository;

  const GetTopBrandsUseCase(this._repository);

  Future<Result<List<BrandEntity>, Failure>> call() {
    return _repository.getTopBrands();
  }
}