import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stylish_task/domain/entities/user_entity.dart';

part 'setup_account_state.freezed.dart';

@freezed
class SetupAccountState with _$SetupAccountState {
  const factory SetupAccountState({
    String? additionalText,
    UserEntity? userData,
    @Default(false) bool hasError,
    @Default(false) bool hasLoading,
    @Default(false) bool validEmptyField,
    @Default(false) bool isAccountCreated,
    String? errorMessage,
    String? additionalTextError,
  }) = _SetupAccountState;
}
