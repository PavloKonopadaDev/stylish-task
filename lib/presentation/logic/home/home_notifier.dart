import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stylish_task/data/api/store_api/local_storage_api.dart';
import 'package:stylish_task/domain/use_cases/auth_use_cases.dart';
import 'package:stylish_task/injector.dart';

import 'home_state.dart';

final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>(
  (ref) => HomeNotifier(ref),
);

class HomeNotifier extends StateNotifier<HomeState> {
  HomeNotifier(this.ref) : super(const HomeState()) {
    _loadUserData();
  }

  final Ref ref;

  Future<void> _loadUserData() async {
    try {
      state = state.copyWith(hasLoading: true);

      final authUseCases = getIt<AuthUseCases>();
      final currentUser = authUseCases.currentUser;

      if (currentUser != null) {
        final userData = await authUseCases.getUserData(currentUser.id);

        state = state.copyWith(
          userData: userData ?? currentUser,
          hasLoading: false,
        );
      } else {
        state = state.copyWith(hasLoading: false);
      }
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        hasLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> refreshUserData() async {
    try {
      state = state.copyWith(isRefreshing: true);

      final authUseCases = getIt<AuthUseCases>();
      final currentUser = authUseCases.currentUser;

      if (currentUser != null) {
        final userData = await authUseCases.getUserData(currentUser.id);

        state = state.copyWith(
          userData: userData ?? currentUser,
          isRefreshing: false,
        );
      } else {
        state = state.copyWith(isRefreshing: false);
      }
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        isRefreshing: false,
        errorMessage: e.toString(),
      );
    }
  }

  Future<void> logout() async {
    try {
      state = state.copyWith(hasLoading: true);

      final authUseCases = getIt<AuthUseCases>();
      await authUseCases.signOut();

      final localStorage = getIt<LocalStorageApi>();
      await localStorage.clearLocalData();

      state = state.copyWith(userData: null, hasLoading: false);
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        hasLoading: false,
        errorMessage: e.toString(),
      );
    }
  }
}
