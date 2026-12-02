import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:k_code/features/auth/data/models/skin_type_model.dart';
import 'package:k_code/features/auth/data/models/user_model.dart';
import 'package:k_code/features/auth/domain/entities/auth_session_entity.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';
import 'package:k_code/features/auth/domain/repositories/auth_repository.dart';
import 'package:k_code/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/login_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/logout_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/register_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:k_code/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_state.dart';
import 'package:k_code/features/profile/data/models/loyalty_profile_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_tier_model.dart';
import 'package:k_code/src/core/error/failure.dart';
import 'package:multiple_result/multiple_result.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;
  final RegisterUseCase registerUseCase;
  final VerifyOtpUseCase verifyOtpUseCase;
  final ResendOtpUseCase resendOtpUseCase;
  final LogoutUseCase logoutUseCase;
  final GetProfileUseCase getProfileUseCase;
  final AuthRepository authRepository;

  AuthCubit({
    required this.loginUseCase,
    required this.registerUseCase,
    required this.verifyOtpUseCase,
    required this.resendOtpUseCase,
    required this.logoutUseCase,
    required this.getProfileUseCase,
    required this.authRepository,
  }) : super(const AuthState());

  @override
  void emit(AuthState state) {
    if (!isClosed) {
      super.emit(state);
    }
  }

  Future<void> checkAuthStatus() async {
    final isAuth = await authRepository.isAuthenticated();
    if (isAuth) {
      final user = await authRepository.getCachedUser();
      emit(state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
        isLoadingProfile: user == null,
      ));
      // Refresh fresh profile, loyalty, and skin data in background
      await loadFullProfile();
    } else {
      emit(state.copyWith(
        status: AuthStatus.unauthenticated,
        isLoadingProfile: false,
      ));
    }
  }

  /// Calls [checkAuthStatus] only when not already authenticated.
  /// Used by ProfileTabView to avoid redundant API calls on every tab visit.
  Future<void> maybeCheckAuthStatus() async {
    if (state.status != AuthStatus.authenticated) {
      await checkAuthStatus();
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      clearError: true,
      clearSuccess: true,
    ));

    final result = await loginUseCase(LoginParams(
      email: email,
      password: password,
    ));

    result.when(
      (session) {
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          session: session,
          user: session.user,
        ));
      },
      (failure) {
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.serverException.message,
        ));
      },
    );
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
    required String phone,
    String? birthDate,
    int? skinTypeId,
  }) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      clearError: true,
      clearSuccess: true,
    ));

    final result = await registerUseCase(RegisterParams(
      name: name,
      email: email,
      password: password,
      passwordConfirmation: passwordConfirmation,
      phone: phone,
      birthDate: birthDate,
      skinTypeId: skinTypeId,
    ));

    result.when(
      (message) {
        emit(state.copyWith(
          status: AuthStatus.registeredNeedsOtp,
          pendingEmail: email,
          successMessage: message,
        ));
      },
      (failure) {
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.serverException.message,
        ));
      },
    );
  }

  Future<void> verifyOtp({
    required String email,
    required String code,
  }) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      clearError: true,
      clearSuccess: true,
    ));

    final result = await verifyOtpUseCase(VerifyOtpParams(
      email: email,
      code: code,
    ));

    result.when(
      (session) {
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          session: session,
          user: session.user,
        ));
      },
      (failure) {
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.serverException.message,
        ));
      },
    );
  }

  Future<void> resendOtp({required String email}) async {
    emit(state.copyWith(isResendingOtp: true, clearError: true));

    final result = await resendOtpUseCase(email);

    result.when(
      (message) {
        emit(state.copyWith(
          isResendingOtp: false,
          successMessage: message,
        ));
      },
      (failure) {
        emit(state.copyWith(
          isResendingOtp: false,
          errorMessage: failure.serverException.message,
        ));
      },
    );
  }

  Future<void> getProfile() async {
    final result = await getProfileUseCase();
    result.when(
      (user) {
        emit(state.copyWith(user: user));
      },
      (_) {},
    );
  }

  Future<void> loadFullProfile() async {
    emit(state.copyWith(isLoadingProfile: true));

    final profileFuture = authRepository.getProfile();
    final levelsFuture = authRepository.getLoyaltyLevels();
    final skinTypesFuture = authRepository.getSkinTypes();

    final results = await Future.wait([
      profileFuture,
      levelsFuture,
      skinTypesFuture,
    ]);

    final profileResult = results[0] as Result<UserEntity, Failure>;
    final levelsResult = results[1] as Result<List<LoyaltyTierModel>, Failure>;
    final skinTypesResult = results[2] as Result<List<SkinTypeModel>, Failure>;

    UserEntity? updatedUser = state.user;
    profileResult.when(
      (u) => updatedUser = u,
      (_) {},
    );

    List<LoyaltyTierModel> levels = state.loyaltyLevels;
    levelsResult.when(
      (lvl) => levels = lvl,
      (_) {},
    );

    List<SkinTypeModel> skinTypes = state.skinTypes;
    skinTypesResult.when(
      (st) => skinTypes = st,
      (_) {},
    );

    LoyaltyProfileModel? loyaltyProfile = state.loyaltyProfile;
    final loyaltyResult =
        await authRepository.getLoyaltyProfile(availableTiers: levels);
    loyaltyResult.when(
      (lp) => loyaltyProfile = lp,
      (_) {
        if (updatedUser != null && levels.isNotEmpty) {
          loyaltyProfile = LoyaltyProfileModel.fromJson(
            {'points': updatedUser!.points},
            availableTiers: levels,
          );
        }
      },
    );

    emit(state.copyWith(
      status: AuthStatus.authenticated,
      user: updatedUser,
      loyaltyLevels: levels,
      skinTypes: skinTypes,
      loyaltyProfile: loyaltyProfile,
      isLoadingProfile: false,
    ));
  }

  Future<bool> updateQuote(String quote) async {
    final result = await authRepository.updateProfileQuote(quote);
    return result.when(
      (savedQuote) {
        if (state.user != null && state.user is UserModel) {
          final updatedUser =
              (state.user as UserModel).copyWith(quote: savedQuote);
          emit(state.copyWith(user: updatedUser));
        }
        return true;
      },
      (_) => false,
    );
  }

  Future<void> logout({bool allDevices = false}) async {
    emit(state.copyWith(status: AuthStatus.loading));
    await logoutUseCase(allDevices: allDevices);
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }

  Future<void> loginWithToken(String token, {String? refreshToken}) async {
    emit(state.copyWith(
      status: AuthStatus.loading,
      clearError: true,
      clearSuccess: true,
    ));

    await authRepository.saveSession(
      token: token,
      refreshToken: refreshToken,
    );

    final profileResult = await getProfileUseCase();
    await profileResult.when(
      (user) async {
        if (user is UserModel) {
          await authRepository.saveSession(
            token: token,
            refreshToken: refreshToken,
            user: user,
          );
        }
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          session: AuthSessionEntity(
            token: token,
            refreshToken: refreshToken,
            user: user,
          ),
        ));
      },
      (failure) async {
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          session: AuthSessionEntity(
            token: token,
            refreshToken: refreshToken,
            user: const UserEntity(id: 0, name: 'عضوة KCODE', email: ''),
          ),
        ));
      },
    );

    // Populate loyalty profile and levels
    await loadFullProfile();
  }

  Future<bool> updateProfile({
    String? name,
    String? phone,
    String? birthDate,
    String? quote,
    int? skinTypeId,
    String? currentPassword,
    File? image,
  }) async {
    emit(state.copyWith(status: AuthStatus.loading, clearError: true));

    final result = await authRepository.updateProfile(
      name: name,
      phone: phone,
      birthDate: birthDate,
      quote: quote,
      skinTypeId: skinTypeId,
      currentPassword: currentPassword,
      image: image,
    );

    final isSuccess = await result.when(
      (user) async {
        emit(state.copyWith(
          status: AuthStatus.authenticated,
          user: user,
          successMessage: 'Profile updated successfully',
        ));
        await loadFullProfile();
        return true;
      },
      (failure) async {
        emit(state.copyWith(
          status: AuthStatus.error,
          errorMessage: failure.serverException.message,
        ));
        return false;
      },
    );
    return isSuccess;
  }

  Future<bool> updateAvatar(File imageFile, {String? currentPassword}) async {
    return await updateProfile(
      image: imageFile,
      currentPassword: currentPassword,
    );
  }

  void clearMessages() {
    emit(state.copyWith(clearError: true, clearSuccess: true));
  }
}
