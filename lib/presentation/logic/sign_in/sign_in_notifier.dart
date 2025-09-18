import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stylish_task/data/api/store_api/local_storage_api.dart';
import 'package:stylish_task/domain/use_cases/auth_use_cases.dart';
import 'package:stylish_task/injector.dart';
import 'package:stylish_task/presentation/utils/validation_utils.dart';

import 'sign_in_state.dart';

final signInProvider = StateNotifierProvider<SignInNotifier, SignInState>(
  (ref) => SignInNotifier(ref),
);

class SignInNotifier extends StateNotifier<SignInState> {
  SignInNotifier(this.ref) : super(const SignInState());

  final Ref ref;

  set email(String value) {
    final emailError = ValidationUtils.getEmailError(value);
    state = state.copyWith(email: value, emailError: emailError);
    validEmptyFields();
  }

  bool? get emailEmpty => state.email?.isEmpty;

  bool? get passwordEmpty => state.password?.isEmpty;

  set password(String value) {
    final passwordError = ValidationUtils.getPasswordError(value);
    state = state.copyWith(password: value, passwordError: passwordError);
    validEmptyFields();
  }

  void validEmptyFields() {
    final isValid =
        (state.email != null && state.email!.isNotEmpty) &&
        (state.password != null && state.password!.isNotEmpty) &&
        state.emailError == null &&
        state.passwordError == null;

    state = state.copyWith(validEmptyField: isValid);
  }

  Future<void> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      state = state.copyWith(
        email: email,
        password: password,
        hasLoading: true,
        hasAuthError: false,
      );

      final authUseCases = getIt<AuthUseCases>();
      final user = await authUseCases.signIn(email: email, password: password);
      final localStorage = getIt<LocalStorageApi>();
      await localStorage.setLoggedIn(true);
      await localStorage.saveUserEmail(email);
      await localStorage.setUserId(user.id);

      state = state.copyWith(
        userData: user,
        isAuthenticated: true,
        hasLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        hasAuthError: true,
        hasLoading: false,
        errorMessage: e.toString(),
      );
    }
  }

  void visiblePassword() {
    state = state.copyWith(visiblePassword: !state.visiblePassword);
  }

  void clearAuthError() {
    state = state.copyWith(hasAuthError: false, errorMessage: null);
  }
}
