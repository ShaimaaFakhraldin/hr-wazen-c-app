import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/onboarding/data/models/onboarding_model.dart';

part 'onboarding_state.freezed.dart';

@freezed
sealed class OnboardingState with _$OnboardingState {
  const factory OnboardingState.loaded({
    required List<OnboardingModel> pages,
    required int currentPage,
  }) = _Loaded;

  const factory OnboardingState.initial() = _Initial;
}
