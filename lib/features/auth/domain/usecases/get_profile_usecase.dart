import 'package:multiple_result/multiple_result.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/src/core/error/failure.dart';

class GetProfileUseCase {
  final AuthRepository _repository;

  const GetProfileUseCase(this._repository);

  Future<Result<UserEntity, Failure>> call() {
    return _repository.getProfile();
  }
}
