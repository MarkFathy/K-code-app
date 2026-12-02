import 'package:multiple_result/multiple_result.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/src/core/error/failure.dart';

class LogoutUseCase {
  final AuthRepository _repository;

  const LogoutUseCase(this._repository);

  Future<Result<bool, Failure>> call({bool allDevices = false}) {
    return _repository.logout(allDevices: allDevices);
  }
}
