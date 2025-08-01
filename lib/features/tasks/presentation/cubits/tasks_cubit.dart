import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@injectable
class TasksCubit extends Cubit<TasksState> {
  TasksCubit() : super(const TasksState.initial());
  DateTime selectedDate = DateTime.now();

  /// Handle date selection
  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;
    if (withLoading) {
      emit(const TasksState.loading());
      await Future.delayed(const Duration(seconds: 3)).then((_) {});
    }
    emit(TasksState.onDateSelectedChange(selectedDate));
    await loadTasksForSelectedDate(withLoading);
  }

  /// Load tasks for the selected date
  Future<void> loadTasksForSelectedDate(bool withLoading) async {
    emit(TasksState.loadTasksList(SampleData.getTasksForDate(selectedDate)));
  }

  @override
  void emit(TasksState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
