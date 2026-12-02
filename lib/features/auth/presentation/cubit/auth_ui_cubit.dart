import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:k_code/features/auth/presentation/cubit/auth_ui_state.dart';
import 'package:k_code/src/core/models/drop_down_model.dart';

class AuthUiCubit extends Cubit<AuthUiState> {
  AuthUiCubit() : super(const AuthUiState());

  void selectTab(AuthTab tab) {
    if (state.activeTab == tab) return;
    emit(state.copyWith(activeTab: tab));
  }

  void toggleRememberMe(bool? value) {
    emit(state.copyWith(rememberMe: value ?? !state.rememberMe));
  }

  void selectCountryCode(String code) {
    emit(state.copyWith(countryCode: code));
  }

  void selectSkinType(DropDownModel? skinType) {
    emit(state.copyWith(selectedSkinType: skinType));
  }
}

