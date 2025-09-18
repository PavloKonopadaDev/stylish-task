import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stylish_task/domain/entities/user_entity.dart';

part 'sign_up_state.freezed.dart';

@freezed
class SignUpState with _$SignUpState {
  const factory SignUpState({
    String? email,
    String? password,
    String? confirmPassword,
    UserEntity? userData,
    @Default(false) bool hasAuthError,
    @Default(false) bool hasLoading,
    @Default(false) bool validEmptyField,
    @Default(false) bool visiblePassword,
    @Default(false) bool visibleConfirmPassword,
    @Default(false) bool isAuthenticated,
    String? errorMessage,
    String? emailError,
    String? passwordError,
    String? confirmPasswordError,
  }) = _SignUpState;
}
