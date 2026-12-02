import 'package:multiple_result/multiple_result.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/src/core/error/failure.dart';

class ResendOtpUseCase {
  final AuthRepository _repository;

  const ResendOtpUseCase(this._repository);

  Future<Result<String, Failure>> call(String email) {
    return _repository.resendOtp(email: email);
  }
}
