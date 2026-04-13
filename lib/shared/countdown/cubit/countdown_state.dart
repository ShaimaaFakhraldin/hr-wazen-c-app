import 'package:freezed_annotation/freezed_annotation.dart';

part 'countdown_state.freezed.dart';

@freezed
sealed class CountdownState with _$CountdownState {
  const factory CountdownState.initial(int duration) = _CountdownInitial;

  const factory CountdownState.running(int timeLeft) = _CountdownRunning;

  const factory CountdownState.paused(int timeLeft) = _CountdownPaused;

  const factory CountdownState.completed() = _CountdownCompleted;
}
