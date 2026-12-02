import 'package:multiple_result/multiple_result.dart';
import 'package:k_code/features/auth/domain/entities/auth_session_entity.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/src/core/error/failure.dart';

class VerifyOtpParams {
  final String email;
  final String code;

  const VerifyOtpParams({
    required this.email,
    required this.code,
  });
}

class VerifyOtpUseCase {
  final AuthRepository _repository;

  const VerifyOtpUseCase(this._repository);

  Future<Result<AuthSessionEntity, Failure>> call(VerifyOtpParams params) {
    return _repository.verifyOtp(
      email: params.email,
      code: params.code,
    );
  }
}
