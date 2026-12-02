import 'package:equatable/equatable.dart';
import 'package:k_code/src/core/models/drop_down_model.dart';

enum AuthTab { login, register }

class AuthUiState extends Equatable {
  final AuthTab activeTab;
  final bool rememberMe;
  final String countryCode;
  final DropDownModel? selectedSkinType;

  const AuthUiState({
    this.activeTab = AuthTab.login,
    this.rememberMe = true,
    this.countryCode = '+968',
    this.selectedSkinType,
  });

  AuthUiState copyWith({
    AuthTab? activeTab,
    bool? rememberMe,
    String? countryCode,
    DropDownModel? selectedSkinType,
  }) {
    return AuthUiState(
      activeTab: activeTab ?? this.activeTab,
      rememberMe: rememberMe ?? this.rememberMe,
      countryCode: countryCode ?? this.countryCode,
      selectedSkinType: selectedSkinType ?? this.selectedSkinType,
    );
  }

  @override
  List<Object?> get props => [
        activeTab,
        rememberMe,
        countryCode,
        selectedSkinType,
      ];
}

