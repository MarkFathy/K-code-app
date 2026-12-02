import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:k_code/features/main_nav/presentation/cubit/main_nav_state.dart';

class MainNavCubit extends Cubit<MainNavState> {
  MainNavCubit() : super(const MainNavState());

  void changeTab(MainNavTab tab) {
    if (state.currentTab != tab) {
      emit(state.copyWith(currentTab: tab));
    }
  }

  void updateCartCount(int count) {
    emit(state.copyWith(cartItemCount: count));
  }
}
