import 'dart:io';

import 'package:k_code/features/auth/data/models/skin_type_model.dart';
import 'package:k_code/features/auth/domain/entities/auth_session_entity.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';
import 'package:k_code/features/profile/data/models/loyalty_profile_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_tier_model.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

abstract class AuthRepository {
  Future<Result<AuthSessionEntity, Failure>> login({
    required String email,
    required String password,
  });

  Future<Result<String, Failure>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phone,
    String? birthDate,
    int? skinTypeId,
  });

  Future<Result<AuthSessionEntity, Failure>> verifyOtp({
    required String email,
    required String code,
  });

  Future<Result<String, Failure>> resendOtp({
    required String email,
  });

  Future<Result<UserEntity, Failure>> getProfile();

  Future<Result<LoyaltyProfileModel, Failure>> getLoyaltyProfile({
    List<LoyaltyTierModel> availableTiers = const [],
  });

  Future<Result<List<LoyaltyTierModel>, Failure>> getLoyaltyLevels();

  Future<Result<List<SkinTypeModel>, Failure>> getSkinTypes();

  Future<Result<String, Failure>> getProfileQuote();

  Future<Result<String, Failure>> updateProfileQuote(String quote);

  Future<Result<bool, Failure>> logout({bool allDevices = false});

  Future<UserEntity?> getCachedUser();

  Future<bool> isAuthenticated();

  Future<void> saveSession({
    required String token,
    String? refreshToken,
    UserEntity? user,
  });

  Future<Result<UserEntity, Failure>> updateProfile({
    String? name,
    String? phone,
    String? birthDate,
    String? quote,
    int? skinTypeId,
    String? currentPassword,
    File? image,
  });
}
