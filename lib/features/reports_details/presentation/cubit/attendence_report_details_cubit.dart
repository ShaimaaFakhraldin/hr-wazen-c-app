import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:hr_wazen/core/eventbus/event_bus_manager.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendence_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/dummy/details_data.dart';

@injectable
class AttendenceReportDetailsCubit extends Cubit<AttendenceReportDetailsState> {
  AttendenceReportDetailsCubit()
      : super(const AttendenceReportDetailsState.initial()) {
    // 🔁 Listen to RefreshDetailsReportEvent
    _subscription = eventBus.on<RefreshDetailsReportEvent>().listen((event) {
      onDateSelected(event.date, withLoading: true);
    });
  }

  late final StreamSubscription _subscription;
  DateTime selectedDate = DateTime.now();

  /// Handle date selection
  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;

    if (withLoading) {
      emit(const AttendenceReportDetailsState.loading());
      await Future.delayed(const Duration(seconds: 3));

    }

    emit(AttendenceReportDetailsState.onDateSelectedChange(selectedDate));
    await getReportDetailsForSelectedDate(withLoading);
  }

  /// Load report details for the selected date
  Future<void> getReportDetailsForSelectedDate(bool withLoading) async {
    final reportDetails = DetailsData.getReportDetailsForDate(selectedDate);
    emit(AttendenceReportDetailsState.loadReportDetailsList(reportDetails,selectedDate));
  }

  @override
  Future<void> close() {
    _subscription.cancel(); // Clean up to prevent memory leaks
    return super.close();
  }
}
