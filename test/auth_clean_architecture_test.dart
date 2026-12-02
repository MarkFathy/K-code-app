import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:k_code/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:k_code/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:k_code/features/auth/data/models/auth_session_model.dart';
import 'package:k_code/features/auth/data/models/skin_type_model.dart';
import 'package:k_code/features/auth/data/models/user_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_profile_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_tier_model.dart';
import 'package:k_code/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:k_code/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/login_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/logout_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/register_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_state.dart';
import 'package:k_code/src/core/shared/response_model.dart';

class FakeRemoteDataSource implements AuthRemoteDataSource {
  UserModel currentUser = const UserModel(
    id: 1,
    name: 'Noura Al-Harthy',
    email: 'noura@example.com',
    phone: '+96891234567',
    points: 250,
  );
  @override
  Future<ResponseModel<AuthSessionModel>> login({
    required String email,
    required String password,
  }) async {
    return ResponseModel(
      success: true,
      message: 'Login success',
      data: AuthSessionModel.fromJson({
        'token': 'mock_token_123',
        'refresh_token': 'mock_refresh_456',
        'user': {
          'id': 1,
          'name': 'Noura Al-Harthy',
          'email': email,
          'phone': '+96891234567',
          'points': 100,
          'is_active': true,
        },
      }),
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
    return ResponseModel(
      success: true,
      message: 'OTP sent to email',
      data: null,
    );
  }

  @override
  Future<ResponseModel<AuthSessionModel>> verifyOtp({
    required String email,
    required String code,
  }) async {
    return ResponseModel(
      success: true,
      message: 'Account verified',
      data: AuthSessionModel.fromJson({
        'token': 'activated_token_789',
        'user': {
          'id': 1,
          'name': 'Noura Al-Harthy',
          'email': email,
          'is_active': true,
        },
      }),
    );
  }

  @override
  Future<ResponseModel<dynamic>> resendOtp({required String email}) async {
    return ResponseModel(
      success: true,
      message: 'OTP resent',
      data: null,
    );
  }

  @override
  Future<ResponseModel<UserModel>> getProfile() async {
    return ResponseModel(
      success: true,
      message: 'Profile loaded',
      data: currentUser,
    );
  }

  @override
  Future<ResponseModel<dynamic>> logout({bool allDevices = false}) async {
    return ResponseModel(
      success: true,
      message: 'Logged out',
      data: null,
    );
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
    currentUser = currentUser.copyWith(
      name: name ?? currentUser.name,
      phone: phone ?? currentUser.phone,
      birthDate: birthDate ?? currentUser.birthDate,
      quote: quote ?? currentUser.quote,
      skinTypeId: skinTypeId ?? currentUser.skinTypeId,
    );
    return ResponseModel(
      success: true,
      message: 'Profile updated',
      data: currentUser,
    );
  }

  @override
  Future<ResponseModel<LoyaltyProfileModel>> getLoyaltyProfile({
    List<LoyaltyTierModel> availableTiers = const [],
  }) async {
    return ResponseModel(
      success: true,
      message: 'Loyalty loaded',
      data: LoyaltyProfileModel.fromJson(
        {'points': 250},
        availableTiers: availableTiers,
      ),
    );
  }

  @override
  Future<ResponseModel<List<LoyaltyTierModel>>> getLoyaltyLevels() async {
    return ResponseModel(
      success: true,
      message: 'Levels loaded',
      data: [
        const LoyaltyTierModel(
          id: 1,
          name: 'المبتدئة',
          description: 'مرحباً بك',
          policy: '1 نقطة لكل 10 ريال',
          minPoints: 0,
          maxPoints: 199,
          icon: '🌱',
          sortOrder: 1,
        ),
      ],
    );
  }

  @override
  Future<ResponseModel<List<SkinTypeModel>>> getSkinTypes() async {
    return ResponseModel(
      success: true,
      message: 'Skin types loaded',
      data: [
        const SkinTypeModel(
          id: 1,
          name: 'دهنية',
          description: 'إفراز مفرط للدهون',
        ),
      ],
    );
  }

  @override
  Future<ResponseModel<String>> getProfileQuote() async {
    return ResponseModel(
      success: true,
      message: 'Quote loaded',
      data: 'Consistency is the key to healthy skin.',
    );
  }

  @override
  Future<ResponseModel<String>> updateProfileQuote(String quote) async {
    return ResponseModel(
      success: true,
      message: 'Quote updated',
      data: quote,
    );
  }
}

class FakeLocalDataSource implements AuthLocalDataSource {
  String? token;
  String? refreshToken;
  UserModel? user;

  @override
  Future<void> saveToken(String t) async => token = t;

  @override
  Future<String?> getToken() async => token;

  @override
  Future<void> saveRefreshToken(String rt) async => refreshToken = rt;

  @override
  Future<String?> getRefreshToken() async => refreshToken;

  @override
  Future<void> saveUser(UserModel u) async => user = u;

  @override
  Future<UserModel?> getUser() async => user;

  @override
  Future<void> clearAuthData() async {
    token = null;
    refreshToken = null;
    user = null;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeRemoteDataSource fakeRemote;
  late FakeLocalDataSource fakeLocal;
  late AuthRepositoryImpl repository;
  late LoginUseCase loginUseCase;
  late RegisterUseCase registerUseCase;
  late VerifyOtpUseCase verifyOtpUseCase;
  late ResendOtpUseCase resendOtpUseCase;
  late LogoutUseCase logoutUseCase;
  late GetProfileUseCase getProfileUseCase;
  late AuthCubit cubit;

  setUp(() {
    fakeRemote = FakeRemoteDataSource();
    fakeLocal = FakeLocalDataSource();
    repository = AuthRepositoryImpl(
      remoteDataSource: fakeRemote,
      localDataSource: fakeLocal,
    );
    loginUseCase = LoginUseCase(repository);
    registerUseCase = RegisterUseCase(repository);
    verifyOtpUseCase = VerifyOtpUseCase(repository);
    resendOtpUseCase = ResendOtpUseCase(repository);
    logoutUseCase = LogoutUseCase(repository);
    getProfileUseCase = GetProfileUseCase(repository);
    cubit = AuthCubit(
      loginUseCase: loginUseCase,
      registerUseCase: registerUseCase,
      verifyOtpUseCase: verifyOtpUseCase,
      resendOtpUseCase: resendOtpUseCase,
      logoutUseCase: logoutUseCase,
      getProfileUseCase: getProfileUseCase,
      authRepository: repository,
    );
  });

  group('Auth Clean Architecture Unit Tests', () {
    test('UserModel and AuthSessionModel JSON serialization', () {
      final json = {
        'token': 'tok_123',
        'refresh_token': 'ref_456',
        'user': {
          'id': 10,
          'name': 'Test User',
          'email': 'test@kcodeskin.com',
          'phone': '+96899998888',
          'points': 50,
          'is_active': true,
        },
      };

      final session = AuthSessionModel.fromJson(json);
      expect(session.token, 'tok_123');
      expect(session.refreshToken, 'ref_456');
      expect(session.user.name, 'Test User');
      expect(session.user.points, 50);
      expect(session.user.isVerified, isTrue);

      final outJson = session.toJson();
      expect(outJson['token'], 'tok_123');
    });

    test('LoginUseCase logs in and persists session to local data source', () async {
      final result = await loginUseCase(const LoginParams(
        email: 'noura@example.com',
        password: 'Password123',
      ));

      expect(result.isSuccess(), isTrue);
      final session = result.tryGetSuccess();
      expect(session?.token, 'mock_token_123');
      expect(fakeLocal.token, 'mock_token_123');
      expect(fakeLocal.refreshToken, 'mock_refresh_456');
      expect(fakeLocal.user?.name, 'Noura Al-Harthy');
    });

    test('RegisterUseCase sends OTP and returns success message', () async {
      final result = await registerUseCase(const RegisterParams(
        name: 'Noura Al-Harthy',
        email: 'noura@example.com',
        password: 'Password123',
        passwordConfirmation: 'Password123',
        phone: '+96891234567',
      ));

      expect(result.isSuccess(), isTrue);
      expect(result.tryGetSuccess(), 'OTP sent to email');
    });

    test('VerifyOtpUseCase verifies code and activates account session', () async {
      final result = await verifyOtpUseCase(const VerifyOtpParams(
        email: 'noura@example.com',
        code: '123456',
      ));

      expect(result.isSuccess(), isTrue);
      final session = result.tryGetSuccess();
      expect(session?.token, 'activated_token_789');
      expect(fakeLocal.token, 'activated_token_789');
    });

    test('Logout clears local session data', () async {
      await fakeLocal.saveToken('existing_token');
      expect(await repository.isAuthenticated(), isTrue);

      final logoutResult = await logoutUseCase();
      expect(logoutResult.isSuccess(), isTrue);
      expect(await repository.isAuthenticated(), isFalse);
      expect(fakeLocal.token, isNull);
    });

    test('AuthCubit login workflow transitions states correctly', () async {
      expect(cubit.state.status, AuthStatus.initial);

      await cubit.login(email: 'noura@example.com', password: 'Password123');

      expect(cubit.state.status, AuthStatus.authenticated);
      expect(cubit.state.user?.name, 'Noura Al-Harthy');
      expect(cubit.state.session?.token, 'mock_token_123');
    });

    test('AuthCubit register workflow transitions to registeredNeedsOtp', () async {
      await cubit.register(
        name: 'Noura Al-Harthy',
        email: 'noura@example.com',
        password: 'Password123',
        passwordConfirmation: 'Password123',
        phone: '+96891234567',
      );

      expect(cubit.state.status, AuthStatus.registeredNeedsOtp);
      expect(cubit.state.pendingEmail, 'noura@example.com');
      expect(cubit.state.successMessage, 'OTP sent to email');
    });

    test('AuthCubit updateProfile updates user details successfully', () async {
      final success = await cubit.updateProfile(
        name: 'Noura Updated',
        phone: '+96899999999',
      );

      expect(success, isTrue);
      expect(cubit.state.status, AuthStatus.authenticated);
      expect(cubit.state.user?.name, 'Noura Updated');
      expect(cubit.state.user?.phone, '+96899999999');
    });
  });
}
