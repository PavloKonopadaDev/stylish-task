import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stylish_task/data/api/store_api/local_storage_api.dart';
import 'package:stylish_task/injector.dart';

import 'onboarding_state.dart';

final onboardingProvider =
    StateNotifierProvider<OnboardingNotifier, OnboardingState>(
      (ref) => OnboardingNotifier(ref),
    );

class OnboardingNotifier extends StateNotifier<OnboardingState> {
  OnboardingNotifier(this.ref) : super(const OnboardingState());

  final Ref ref;

  void nextPage() {
    if (state.currentPage < 2) {
      state = state.copyWith(currentPage: state.currentPage + 1);
    }
  }

  void previousPage() {
    if (state.currentPage > 0) {
      state = state.copyWith(currentPage: state.currentPage - 1);
    }
  }

  void setPage(int page) {
    state = state.copyWith(currentPage: page);
  }

  Future<void> completeOnboarding() async {
    try {
      state = state.copyWith(hasLoading: true);

      final localStorage = getIt<LocalStorageApi>();
      await localStorage.setOnboardingCompleted(true);

      state = state.copyWith(isCompleted: true, hasLoading: false);
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        hasLoading: false,
        errorMessage: e.toString(),
      );
    }
  }
}
