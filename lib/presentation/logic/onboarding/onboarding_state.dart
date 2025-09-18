import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_state.freezed.dart';

@freezed
class OnboardingState with _$OnboardingState {
  const factory OnboardingState({
    @Default(0) int currentPage,
    @Default(false) bool isCompleted,
    @Default(false) bool hasLoading,
    @Default(false) bool hasError,
    String? errorMessage,
  }) = _OnboardingState;
}