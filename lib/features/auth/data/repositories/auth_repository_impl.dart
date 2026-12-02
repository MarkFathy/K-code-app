import 'dart:io';

import 'package:k_code/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:k_code/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:k_code/features/auth/data/models/skin_type_model.dart';
import 'package:k_code/features/auth/data/models/user_model.dart';
import 'package:k_code/features/auth/domain/entities/auth_session_entity.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/features/profile/data/models/loyalty_profile_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_tier_model.dart';
import 'package:k_code/src/config/res/constants_manager.dart';
import 'package:k_code/src/core/error/exceptions.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:k_code/src/core/network/network_service.dart';
import 'package:multiple_result/multiple_result.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  const AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Result<AuthSessionEntity, Failure>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await remoteDataSource.login(
        email: email,
        password: password,
      );
      final session = response.data;
      if (session == null) {
        return Error(
          Failure(
            ServerException(
              500,
              false,
              response.message ?? '',
              null,
              null,
            ),
          ),
        );
      }

      if (session.token.isNotEmpty) {
        await localDataSource.saveToken(session.token);
      }
      if (session.refreshToken != null && session.refreshToken!.isNotEmpty) {
        await localDataSource.saveRefreshToken(session.refreshToken!);
      }
      if (session.user is UserModel) {
        await localDataSource.saveUser(session.user as UserModel);
      }
      return Success(session);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<String, Failure>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phone,
    String? birthDate,
    int? skinTypeId,
  }) async {
    try {
      final response = await remoteDataSource.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
        phone: phone,
        birthDate: birthDate,
        skinTypeId: skinTypeId,
      );
      return Success(response.message ?? '');
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<AuthSessionEntity, Failure>> verifyOtp({
    required String email,
    required String code,
  }) async {
    try {
      final response = await remoteDataSource.verifyOtp(
        email: email,
        code: code,
      );
      final session = response.data;
      if (session == null) {
        return Error(
          Failure(
            ServerException(
              500,
              false,
              response.message ?? '',
              null,
              null,
            ),
          ),
        );
      }

      if (session.token.isNotEmpty) {
        await localDataSource.saveToken(session.token);
      }
      if (session.refreshToken != null && session.refreshToken!.isNotEmpty) {
        await localDataSource.saveRefreshToken(session.refreshToken!);
      }
      if (session.user is UserModel) {
        await localDataSource.saveUser(session.user as UserModel);
      }
      return Success(session);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<String, Failure>> resendOtp({
    required String email,
  }) async {
    try {
      final response = await remoteDataSource.resendOtp(email: email);
      return Success(response.message ?? '');
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<UserEntity, Failure>> getProfile() async {
    try {
      final response = await remoteDataSource.getProfile();
      final user = response.data;
      if (user == null) {
        return Error(
          Failure(
            ServerException(
              500,
              false,
              response.message ?? '',
              null,
              null,
            ),
          ),
        );
      }
      await localDataSource.saveUser(user);
      return Success(user);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<LoyaltyProfileModel, Failure>> getLoyaltyProfile({
    List<LoyaltyTierModel> availableTiers = const [],
  }) async {
    try {
      final response = await remoteDataSource.getLoyaltyProfile(
        availableTiers: availableTiers,
      );
      if (response.data == null) {
        return Error(
          Failure(
            ServerException(500, false, response.message ?? '', null, null),
          ),
        );
      }
      return Success(response.data!);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<List<LoyaltyTierModel>, Failure>> getLoyaltyLevels() async {
    try {
      final response = await remoteDataSource.getLoyaltyLevels();
      return Success(response.data ?? <LoyaltyTierModel>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<List<SkinTypeModel>, Failure>> getSkinTypes() async {
    try {
      final response = await remoteDataSource.getSkinTypes();
      return Success(response.data ?? <SkinTypeModel>[]);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<String, Failure>> getProfileQuote() async {
    try {
      final response = await remoteDataSource.getProfileQuote();
      return Success(response.data ?? '');
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<String, Failure>> updateProfileQuote(String quote) async {
    try {
      final response = await remoteDataSource.updateProfileQuote(quote);
      return Success(response.data ?? quote);
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<Result<bool, Failure>> logout({bool allDevices = false}) async {
    try {
      await remoteDataSource.logout(allDevices: allDevices);
      await localDataSource.clearAuthData();
      return const Success(true);
    } on ServerException catch (e) {
      await localDataSource.clearAuthData();
      return Error(Failure(e));
    } catch (e) {
      await localDataSource.clearAuthData();
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }

  @override
  Future<UserEntity?> getCachedUser() async {
    return await localDataSource.getUser();
  }

  @override
  Future<bool> isAuthenticated() async {
    final token = await localDataSource.getToken();
    return token != null && token.isNotEmpty;
  }

  @override
  Future<void> saveSession({
    required String token,
    String? refreshToken,
    UserEntity? user,
  }) async {
    if (token.isNotEmpty) {
      await localDataSource.saveToken(token);
      if (ConstantManager.serviceLocator.isRegistered<NetworkService>()) {
        ConstantManager.serviceLocator.get<NetworkService>().setToken(token);
      }
    }
    if (refreshToken != null && refreshToken.isNotEmpty) {
      await localDataSource.saveRefreshToken(refreshToken);
    }
    if (user is UserModel) {
      await localDataSource.saveUser(user);
    }
  }

  @override
  Future<Result<UserEntity, Failure>> updateProfile({
    String? name,
    String? phone,
    String? birthDate,
    String? quote,
    int? skinTypeId,
    String? currentPassword,
    File? image,
  }) async {
    try {
      final response = await remoteDataSource.updateProfile(
        name: name,
        phone: phone,
        birthDate: birthDate,
        quote: quote,
        skinTypeId: skinTypeId,
        currentPassword: currentPassword,
        image: image,
      );
      final user = response.data;
      if (user != null) {
        await localDataSource.saveUser(user);
        return Success(user);
      }
      return Error(
        Failure(
          ServerException(
            400,
            false,
            response.message ?? 'Update failed',
            null,
            null,
          ),
        ),
      );
    } on ServerException catch (e) {
      return Error(Failure(e));
    } catch (e) {
      return Error(
        Failure(ServerException(500, false, e.toString(), null, null)),
      );
    }
  }
}
