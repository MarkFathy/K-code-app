import 'dart:io';

import 'package:k_code/features/auth/data/models/auth_session_model.dart';
import 'package:k_code/features/auth/data/models/skin_type_model.dart';
import 'package:k_code/features/auth/data/models/user_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_profile_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_tier_model.dart';
import 'package:k_code/src/core/network/api_endpoints.dart';
import 'package:k_code/src/core/network/network_request.dart';
import 'package:k_code/src/core/network/network_service.dart';
import 'package:k_code/src/core/shared/response_model.dart';

abstract class AuthRemoteDataSource {
  Future<ResponseModel<AuthSessionModel?>> login({
    required String email,
    required String password,
  });

  Future<ResponseModel<dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phone,
    String? birthDate,
    int? skinTypeId,
  });

  Future<ResponseModel<AuthSessionModel?>> verifyOtp({
    required String email,
    required String code,
  });

  Future<ResponseModel<dynamic>> resendOtp({
    required String email,
  });

  Future<ResponseModel<UserModel>> getProfile();

  Future<ResponseModel<LoyaltyProfileModel>> getLoyaltyProfile({
    List<LoyaltyTierModel> availableTiers = const [],
  });

  Future<ResponseModel<List<LoyaltyTierModel>>> getLoyaltyLevels();

  Future<ResponseModel<List<SkinTypeModel>>> getSkinTypes();

  Future<ResponseModel<String>> getProfileQuote();

  Future<ResponseModel<String>> updateProfileQuote(String quote);

  Future<ResponseModel<dynamic>> logout({bool allDevices = false});

  Future<ResponseModel<UserModel>> updateProfile({
    String? name,
    String? phone,
    String? birthDate,
    String? quote,
    int? skinTypeId,
    String? currentPassword,
    File? image,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final NetworkService networkService;

  const AuthRemoteDataSourceImpl(this.networkService);

  @override
  Future<ResponseModel<AuthSessionModel?>> login({
    required String email,
    required String password,
  }) async {
    final request = NetworkRequest(
      path: ApiEndpoints.login,
      method: RequestMethod.post,
      body: {
        'email': email.trim(),
        'password': password,
      },
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) =>
          data is Map<String, dynamic> ? AuthSessionModel.fromJson(data) : null,
    );
  }

  @override
  Future<ResponseModel<dynamic>> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phone,
    String? birthDate,
    int? skinTypeId,
  }) async {
    final body = <String, dynamic>{
      'name': name.trim(),
      'email': email.trim(),
      'password': password,
      'password_confirmation': passwordConfirmation,
      'phone': phone.trim(),
      if (birthDate != null && birthDate.isNotEmpty) 'birth_date': birthDate,
      'skin_type_id': ?skinTypeId,
    };

    final request = NetworkRequest(
      path: ApiEndpoints.register,
      method: RequestMethod.post,
      isFormData: true,
      body: body,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(response, (data) => data);
  }

  @override
  Future<ResponseModel<AuthSessionModel?>> verifyOtp({
    required String email,
    required String code,
  }) async {
    final request = NetworkRequest(
      path: ApiEndpoints.verifyOtp,
      method: RequestMethod.post,
      body: {
        'email': email.trim(),
        'code': code.trim(),
      },
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) =>
          data is Map<String, dynamic> ? AuthSessionModel.fromJson(data) : null,
    );
  }

  @override
  Future<ResponseModel<dynamic>> resendOtp({
    required String email,
  }) async {
    final request = NetworkRequest(
      path: ApiEndpoints.resendOtp,
      method: RequestMethod.post,
      body: {
        'email': email.trim(),
      },
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(response, (data) => data);
  }

  @override
  Future<ResponseModel<UserModel>> getProfile() async {
    final request = NetworkRequest(
      path: ApiEndpoints.profile,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => UserModel.fromJson(data as Map<String, dynamic>),
    );
  }

  @override
  Future<ResponseModel<LoyaltyProfileModel>> getLoyaltyProfile({
    List<LoyaltyTierModel> availableTiers = const [],
  }) async {
    final request = NetworkRequest(
      path: ApiEndpoints.loyaltyProfile,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => LoyaltyProfileModel.fromJson(
        data as Map<String, dynamic>,
        availableTiers: availableTiers,
      ),
    );
  }

  @override
  Future<ResponseModel<List<LoyaltyTierModel>>> getLoyaltyLevels() async {
    final request = NetworkRequest(
      path: ApiEndpoints.loyaltyLevels,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) {
        if (data is List) {
          return data
              .map((e) => LoyaltyTierModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        return <LoyaltyTierModel>[];
      },
    );
  }

  @override
  Future<ResponseModel<List<SkinTypeModel>>> getSkinTypes() async {
    final request = NetworkRequest(
      path: ApiEndpoints.skinTypes,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) {
        if (data is List) {
          return data
              .map((e) => SkinTypeModel.fromJson(e as Map<String, dynamic>))
              .toList();
        }
        return <SkinTypeModel>[];
      },
    );
  }

  @override
  Future<ResponseModel<String>> getProfileQuote() async {
    final request = NetworkRequest(
      path: ApiEndpoints.userQuote,
      method: RequestMethod.get,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) {
        if (data is Map<String, dynamic>) {
          return data['quote']?.toString() ?? '';
        }
        return data?.toString() ?? '';
      },
    );
  }

  @override
  Future<ResponseModel<String>> updateProfileQuote(String quote) async {
    final request = NetworkRequest(
      path: ApiEndpoints.userQuote,
      method: RequestMethod.post,
      body: {'quote': quote.trim()},
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) {
        if (data is Map<String, dynamic>) {
          return data['quote']?.toString() ?? quote;
        }
        return quote;
      },
    );
  }

  @override
  Future<ResponseModel<dynamic>> logout({bool allDevices = false}) async {
    final request = NetworkRequest(
      path: allDevices ? ApiEndpoints.logoutAllDevices : ApiEndpoints.logout,
      method: RequestMethod.post,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(response, (data) => data);
  }

  @override
  Future<ResponseModel<UserModel>> updateProfile({
    String? name,
    String? phone,
    String? birthDate,
    String? quote,
    int? skinTypeId,
    String? currentPassword,
    File? image,
  }) async {
    final body = <String, dynamic>{
      if (name != null && name.isNotEmpty) 'name': name.trim(),
      if (phone != null && phone.isNotEmpty) 'phone': phone.trim(),
      if (birthDate != null && birthDate.isNotEmpty) 'birth_date': birthDate,
      if (quote != null && quote.isNotEmpty) 'quote': quote.trim(),
      'skin_type_id': ?skinTypeId,
      if (currentPassword != null && currentPassword.isNotEmpty)
        'current_password': currentPassword,
      'image': ?image,
    };

    final request = NetworkRequest(
      path: ApiEndpoints.updateProfile,
      method: RequestMethod.post,
      isFormData: true,
      body: body,
    );

    final response = await networkService.callApi(request);
    return ResponseModel.fromJson(
      response,
      (data) => UserModel.fromJson(data as Map<String, dynamic>),
    );
  }
}
