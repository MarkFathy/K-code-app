import 'package:k_code/features/home/domain/repositories/home_repository.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class SubscribeNewsletterUseCase {
  final HomeRepository _repository;

  const SubscribeNewsletterUseCase(this._repository);

  Future<Result<bool, Failure>> call(String email) {
    return _repository.subscribeNewsletter(email);
  }
}