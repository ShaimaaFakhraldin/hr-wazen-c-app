import 'package:freezed_annotation/freezed_annotation.dart';

part 'onboarding_state.freezed.dart';

@freezed
class OnboardingState with _$OnboardingState {
  const factory OnboardingState.loaded({
    required List<Map<String, String>> pages,
    required int currentPage,
  }) = _Loaded;

  const factory OnboardingState.initial() = _Initial;
}
