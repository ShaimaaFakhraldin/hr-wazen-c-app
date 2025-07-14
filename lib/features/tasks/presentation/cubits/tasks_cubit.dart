import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/features/tasks/tasks.dart';
import 'package:injectable/injectable.dart';

@injectable
class TasksCubit extends Cubit<TasksState> {
  TasksCubit() : super(const TasksState.initial());
  DateTime selectedDate = DateTime.now();

  /// Handle date selection
  onDateSelected(DateTime date) {
    selectedDate = date;
    emit(TasksState.onDateSelected(date));
    loadTasksForSelectedDate();
  }

  /// Load tasks for the selected date
  loadTasksForSelectedDate() {
    print("selectedDate");
    print(selectedDate);
    emit(const TasksState.loading());
    Future.delayed(const Duration(seconds: 5)).then((_) {
      print("Future");

      emit(TasksState.loadTasksList(SampleData.getTasksForDate(selectedDate)));
    });
  }

  @override
  void emit(TasksState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
