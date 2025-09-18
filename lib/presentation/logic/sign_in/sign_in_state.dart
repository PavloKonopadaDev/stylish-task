import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stylish_task/domain/entities/user_entity.dart';

part 'sign_in_state.freezed.dart';

@freezed
class SignInState with _$SignInState {
  const factory SignInState({
    String? email,
    String? password,
    UserEntity? userData,
    @Default(false) bool hasAuthError,
    @Default(false) bool hasLoading,
    @Default(false) bool validEmptyField,
    @Default(false) bool visiblePassword,
    @Default(false) bool isAuthenticated,
    String? errorMessage,
    String? emailError,
    String? passwordError,
  }) = _SignInState;
}
