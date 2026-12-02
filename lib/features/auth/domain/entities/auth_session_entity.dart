import 'package:equatable/equatable.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';

class AuthSessionEntity extends Equatable {
  final String token;
  final String? refreshToken;
  final UserEntity user;

  const AuthSessionEntity({
    required this.token,
    this.refreshToken,
    required this.user,
  });

  @override
  List<Object?> get props => [token, refreshToken, user];
}
