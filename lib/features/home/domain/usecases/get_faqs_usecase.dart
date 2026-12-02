import 'package:k_code/features/home/domain/entities/faq_entity.dart';
import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class GetFaqsUseCase {
  final HomeRepository _repository;

  const GetFaqsUseCase(this._repository);

  Future<Result<List<FaqEntity>, Failure>> call() {
    return _repository.getFaqs();
  }
}