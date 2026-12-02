import 'package:equatable/equatable.dart';
import 'package:k_code/features/auth/data/models/skin_type_model.dart';
import 'package:k_code/features/auth/domain/entities/auth_session_entity.dart';
import 'package:k_code/features/auth/domain/entities/user_entity.dart';
import 'package:k_code/features/profile/data/models/loyalty_profile_model.dart';
import 'package:k_code/features/profile/data/models/loyalty_tier_model.dart';

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  registeredNeedsOtp,
  error,
}

class AuthState extends Equatable {
  final AuthStatus status;
  final AuthSessionEntity? session;
  final UserEntity? user;
  final String? pendingEmail;
  final String? errorMessage;
  final String? successMessage;
  final bool isResendingOtp;
  final bool isLoadingProfile;
  final LoyaltyProfileModel? loyaltyProfile;
  final List<LoyaltyTierModel> loyaltyLevels;
  final List<SkinTypeModel> skinTypes;

  const AuthState({
    this.status = AuthStatus.initial,
    this.session,
    this.user,
    this.pendingEmail,
    this.errorMessage,
    this.successMessage,
    this.isResendingOtp = false,
    this.isLoadingProfile = false,
    this.loyaltyProfile,
    this.loyaltyLevels = const [],
    this.skinTypes = const [],
  });

  bool get isLoading => status == AuthStatus.loading;

  AuthState copyWith({
    AuthStatus? status,
    AuthSessionEntity? session,
    UserEntity? user,
    String? pendingEmail,
    String? errorMessage,
    String? successMessage,
    bool? isResendingOtp,
    bool? isLoadingProfile,
    LoyaltyProfileModel? loyaltyProfile,
    List<LoyaltyTierModel>? loyaltyLevels,
    List<SkinTypeModel>? skinTypes,
    bool clearError = false,
    bool clearSuccess = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      session: session ?? this.session,
      user: user ?? this.user,
      pendingEmail: pendingEmail ?? this.pendingEmail,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      successMessage:
          clearSuccess ? null : (successMessage ?? this.successMessage),
      isResendingOtp: isResendingOtp ?? this.isResendingOtp,
      isLoadingProfile: isLoadingProfile ?? this.isLoadingProfile,
      loyaltyProfile: loyaltyProfile ?? this.loyaltyProfile,
      loyaltyLevels: loyaltyLevels ?? this.loyaltyLevels,
      skinTypes: skinTypes ?? this.skinTypes,
    );
  }

  @override
  List<Object?> get props => [
        status,
        session,
        user,
        pendingEmail,
        errorMessage,
        successMessage,
        isResendingOtp,
        isLoadingProfile,
        loyaltyProfile,
        loyaltyLevels,
        skinTypes,
      ];
}
