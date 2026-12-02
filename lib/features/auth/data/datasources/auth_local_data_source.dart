import 'dart:convert';
import 'package:k_code/features/auth/data/models/user_model.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/core/helpers/cache_service.dart';

abstract class AuthLocalDataSource {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> saveRefreshToken(String refreshToken);
  Future<String?> getRefreshToken();
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getUser();
  Future<void> clearAuthData();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  const AuthLocalDataSourceImpl();

  @override
  Future<void> saveToken(String token) async {
    await SecureStorage.write(ConstantManager.token, token);
  }

  @override
  Future<String?> getToken() async {
    return await SecureStorage.read(ConstantManager.token);
  }

  @override
  Future<void> saveRefreshToken(String refreshToken) async {
    await SecureStorage.write(ConstantManager.refreshToken, refreshToken);
  }

  @override
  Future<String?> getRefreshToken() async {
    return await SecureStorage.read(ConstantManager.refreshToken);
  }

  @override
  Future<void> saveUser(UserModel user) async {
    await CacheStorage.write(
      ConstantManager.userData,
      jsonEncode(user.toJson()),
    );
  }

  @override
  Future<UserModel?> getUser() async {
    final raw = CacheStorage.read(ConstantManager.userData);
    if (raw == null || raw is! String || raw.isEmpty) {
      return null;
    }
    try {
      final json = jsonDecode(raw);
      if (json is Map<String, dynamic>) {
        return UserModel.fromJson(json);
      }
    } catch (_) {
      return null;
    }
    return null;
  }

  @override
  Future<void> clearAuthData() async {
    await SecureStorage.delete(ConstantManager.token);
    await SecureStorage.delete(ConstantManager.refreshToken);
    await CacheStorage.delete(ConstantManager.userData);
  }
}
