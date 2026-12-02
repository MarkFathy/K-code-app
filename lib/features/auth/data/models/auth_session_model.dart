import 'package:k_code/features/auth/data/models/user_model.dart';
import 'package:k_code/features/auth/domain/entities/auth_session_entity.dart';

class AuthSessionModel extends AuthSessionEntity {
  const AuthSessionModel({
    required super.token,
    super.refreshToken,
    required super.user,
  });

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'] is Map<String, dynamic>
        ? json['user'] as Map<String, dynamic>
        : json;

    return AuthSessionModel(
      token: (json['token'] ?? '').toString(),
      refreshToken: json['refresh_token']?.toString(),
      user: UserModel.fromJson(userJson),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      if (refreshToken != null) 'refresh_token': refreshToken,
      if (user is UserModel) 'user': (user as UserModel).toJson(),
    };
  }
}
