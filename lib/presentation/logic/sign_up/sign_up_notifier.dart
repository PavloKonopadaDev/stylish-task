import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:stylish_task/domain/use_cases/auth_use_cases.dart';
import 'package:stylish_task/injector.dart';
import 'package:stylish_task/presentation/utils/validation_utils.dart';

import 'sign_up_state.dart';

final signUpProvider = StateNotifierProvider<SignUpNotifier, SignUpState>(
  (ref) => SignUpNotifier(ref),
);

class SignUpNotifier extends StateNotifier<SignUpState> {
  SignUpNotifier(this.ref) : super(const SignUpState());

  final Ref ref;

  set email(String value) {
    final emailError = ValidationUtils.getEmailError(value);
    state = state.copyWith(email: value, emailError: emailError);
    validEmptyFields();
  }

  set password(String value) {
    final passwordError = ValidationUtils.getPasswordError(value);
    final confirmPasswordError =
        state.confirmPassword != null
            ? ValidationUtils.getConfirmPasswordError(
              value,
              state.confirmPassword!,
            )
            : null;

    state = state.copyWith(
      password: value,
      passwordError: passwordError,
      confirmPasswordError: confirmPasswordError,
    );
    validEmptyFields();
  }

  set confirmPassword(String value) {
    final confirmPasswordError =
        state.password != null
            ? ValidationUtils.getConfirmPasswordError(state.password!, value)
            : null;

    state = state.copyWith(
      confirmPassword: value,
      confirmPasswordError: confirmPasswordError,
    );
    validEmptyFields();
  }

  void validEmptyFields() {
    final isValid =
        (state.email != null && state.email!.isNotEmpty) &&
        (state.password != null && state.password!.isNotEmpty) &&
        (state.confirmPassword != null && state.confirmPassword!.isNotEmpty) &&
        state.emailError == null &&
        state.passwordError == null &&
        state.confirmPasswordError == null;

    state = state.copyWith(validEmptyField: isValid);
  }

  Future<void> validateAndProceedToSetup({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    try {
      if (password != confirmPassword) {
        state = state.copyWith(
          hasAuthError: true,
          errorMessage: 'Passwords do not match',
        );
        return;
      }

      state = state.copyWith(
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        hasLoading: true,
        hasAuthError: false,
      );

      final authUseCases = getIt<AuthUseCases>();
      final isEmailInUse = await authUseCases.isEmailAlreadyInUse(email);

      if (isEmailInUse) {
        state = state.copyWith(
          hasAuthError: true,
          hasLoading: false,
          errorMessage:
              'This email is already registered. Please use a different email or sign in.',
        );
        return;
      }

      state = state.copyWith(hasLoading: false);
    } catch (e) {
      state = state.copyWith(
        hasAuthError: true,
        hasLoading: false,
        errorMessage: 'Error checking email availability. Please try again.',
      );
    }
  }

  void visiblePassword() {
    state = state.copyWith(visiblePassword: !state.visiblePassword);
  }

  void visibleConfirmPassword() {
    state = state.copyWith(
      visibleConfirmPassword: !state.visibleConfirmPassword,
    );
  }

  void clearAuthError() {
    state = state.copyWith(hasAuthError: false, errorMessage: null);
  }

  void reset() {
    state = const SignUpState();
  }
}
