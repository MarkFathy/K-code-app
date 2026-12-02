import 'package:multiple_result/multiple_result.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/src/core/error/failure.dart';

class RegisterParams {
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;
  final String phone;
  final String? birthDate;
  final int? skinTypeId;

  const RegisterParams({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
    required this.phone,
    this.birthDate,
    this.skinTypeId,
  });
}

class RegisterUseCase {
  final AuthRepository _repository;

  const RegisterUseCase(this._repository);

  Future<Result<String, Failure>> call(RegisterParams params) {
    return _repository.register(
      name: params.name,
      email: params.email,
      password: params.password,
      passwordConfirmation: params.passwordConfirmation,
      phone: params.phone,
      birthDate: params.birthDate,
      skinTypeId: params.skinTypeId,
    );
  }
}
