import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stylish_task/data/api/store_api/local_storage_api.dart';
import 'package:stylish_task/domain/use_cases/auth_use_cases.dart';
import 'package:stylish_task/injector.dart';
import 'package:stylish_task/presentation/logic/sign_up/sign_up_notifier.dart';
import 'package:stylish_task/presentation/utils/validation_utils.dart';

import 'setup_account_state.dart';

final setupAccountProvider =
    StateNotifierProvider<SetupAccountNotifier, SetupAccountState>(
      (ref) => SetupAccountNotifier(ref),
    );

class SetupAccountNotifier extends StateNotifier<SetupAccountState> {
  SetupAccountNotifier(this.ref) : super(const SetupAccountState());

  final Ref ref;

  set additionalText(String value) {
    final textError = ValidationUtils.getAdditionalTextError(value);
    state = state.copyWith(
      additionalText: value,
      additionalTextError: textError,
    );
    validEmptyFields();
  }

  void validEmptyFields() {
    final isValid =
        state.additionalText != null &&
        state.additionalText!.isNotEmpty &&
        state.additionalTextError == null;

    state = state.copyWith(validEmptyField: isValid);
  }

  Future<void> createAccountWithText({required String additionalText}) async {
    try {
      state = state.copyWith(
        additionalText: additionalText,
        hasLoading: true,
        hasError: false,
      );

      final signUpData = ref.read(signUpProvider);

      if (signUpData.email == null || signUpData.password == null) {
        throw Exception(
          'Sign up data is missing. Please go back and fill the form.',
        );
      }

      final authUseCases = getIt<AuthUseCases>();

      final user = await authUseCases.signUp(
        email: signUpData.email!,
        password: signUpData.password!,
      );

      await authUseCases.setupAccount(
        userId: user.id,
        additionalText: additionalText,
      );

      final updatedUser = await authUseCases.getUserData(user.id);

      final localStorage = getIt<LocalStorageApi>();
      await localStorage.setLoggedIn(true);
      await localStorage.saveUserEmail(user.email);
      await localStorage.setUserId(user.id);

      state = state.copyWith(
        userData: updatedUser ?? user,
        isAccountCreated: true,
        hasLoading: false,
      );

      ref.read(signUpProvider.notifier).reset();
    } catch (e) {
      state = state.copyWith(
        hasError: true,
        hasLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  void clearError() {
    state = state.copyWith(hasError: false, errorMessage: null);
  }

  void reset() {
    state = const SetupAccountState();
  }
}
