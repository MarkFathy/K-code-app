import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:k_code/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:k_code/src/core/helpers/cache_service.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  static const String onboardingSeenKey = 'is_onboarding_completed';

  OnboardingCubit() : super(const OnboardingState());

  void setPage(int page) {
    emit(state.copyWith(currentPage: page));
  }

  Future<void> completeOnboarding() async {
    await CacheStorage.write(onboardingSeenKey, true);
    emit(state.copyWith(isCompleted: true));
  }

  static bool hasSeenOnboarding() {
    return CacheStorage.read(onboardingSeenKey) == true;
  }
}
