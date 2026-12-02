import 'package:k_code/features/home/domain/entities/category_entity.dart';
import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetCategoriesUseCase {
  final HomeRepository _repository;

  const GetCategoriesUseCase(this._repository);

  Future<Result<List<CategoryEntity>, Failure>> call() {
    return _repository.getCategories();
  }
}