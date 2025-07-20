import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendence_report_details_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class AttendenceReportDetailsCubit extends Cubit<AttendenceReportDetailsState> {
  AttendenceReportDetailsCubit()
    : super(const AttendenceReportDetailsState.initial());
  DateTime selectedDate = DateTime.now();
  /// Handle date selection
  void onDateSelected(DateTime date) {
    selectedDate = date;
    emit(AttendenceReportDetailsState.onDateSelected(date));
    getReportDetailsForSelectedDate();
  }

   void getReportDetailsForSelectedDate() {
    print("selectedDate");
    print(selectedDate);
    emit(const AttendenceReportDetailsState.loading());
    Future.delayed(const Duration(seconds: 5)).then((_) {
      print("Future");

    //  emit(TasksState.loadTasksList(SampleData.getTasksForDate(selectedDate)));
    });
  }
}
