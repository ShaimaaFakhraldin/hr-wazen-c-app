import 'dart:async';

import 'package:hr_wazen/shared/shared.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class CountdownCubit extends Cubit<CountdownState> {
  CountdownCubit() : super(const CountdownState.initial(0));
  Timer? _timer;
  int _remainingTime = 0;

  void startTimer(int minutes) {
    _remainingTime = minutes * 60; // Convert minutes to seconds
    _startTimer();
    emit(CountdownState.running(_remainingTime));
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingTime > 1) {
        _remainingTime--;
        emit(CountdownState.running(_remainingTime));
      } else {
        _timer?.cancel();
        emit(const CountdownState.completed());
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    if (!isClosed) emit(CountdownState.paused(_remainingTime));
  }

  void resumeTimer() {
    _startTimer();
    if (!isClosed) emit(CountdownState.running(_remainingTime));
  }

  void resetTimer() {
    _timer?.cancel();
    _remainingTime = 0;
    if (!isClosed) emit(const CountdownState.initial(0));
  }

  /// Convert seconds into MM:SS format
  String formatDuration(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    final min = minutes.toString().padLeft(2, '0');
    final sec = seconds.toString().padLeft(2, '0');
    return '$min:$sec';
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }

  @override
  void emit(CountdownState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
