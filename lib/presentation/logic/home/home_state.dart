import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stylish_task/domain/entities/user_entity.dart';

part 'home_state.freezed.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    UserEntity? userData,
    @Default(false) bool hasLoading,
    @Default(false) bool hasError,
    @Default(false) bool isRefreshing,
    String? errorMessage,
  }) = _HomeState;
}
