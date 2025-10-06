import 'dart:async';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/eventbus/event_bus_manager.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports_details/data/model/over_time_details.dart';
import 'package:hr_wazen/features/reports_details/domain/usecase/get_overTime_report_details_use_case.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/over_time_report_details_state.dart';

@injectable
class OverTimeReportDetailsCubit extends Cubit<OverTimeReportDetailsState> {
  OverTimeReportDetailsCubit(this.getOvertimeReportDetailsUseCase)
      : super(const OverTimeReportDetailsState.initial()) {
    _subscription = eventBus.on<RefreshDetailsReportEvent>().listen((event) {
      onDateSelected(event.date, withLoading: true);
    });
  }
  late final StreamSubscription _subscription;
  List<OverTimeDetailsData> allReports = [];
  DateTime selectedDate = DateTime.now();
  final GetOvertimeReportDetailsUseCase getOvertimeReportDetailsUseCase;

  Future<void> fetchReportDetails(
      int reportId,
      String date, {
        bool withLoading = false,
      }) async {
    if (withLoading) {
      emit(const OverTimeReportDetailsState.loading());
    }
    try {
      DateTime newDate = DateFormat('yyyy-MM').parse(date);

      selectedDate=newDate;
      final result = await getOvertimeReportDetailsUseCase.execute(
        reportId,
        date,
      );
      result.fold(
            (failure) => emit(
              OverTimeReportDetailsState.error(failure.message),
        ),
            (response) {
          allReports = response.data;
          _emitFilteredData(selectedDate);
        },
      );
    } catch (e) {
      emit(OverTimeReportDetailsState.error(e.toString()));
    }
  }

  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;
    _emitFilteredData(date);
  }

  void _emitFilteredData(DateTime date) {
    // Find the record matching the selected date
    final matchingReport = allReports.firstWhere(
          (r) {
        try {
          final reportDate = DateTime.parse(r.date.toString());
          return reportDate.year == date.year &&
              reportDate.month == date.month &&
              reportDate.day == date.day;
        } catch (_) {
          return false;
        }
      },
      orElse: () => OverTimeDetailsData(
        date: date.toIso8601String(),
        overtimes: [], // Empty list to avoid null errors
      ),
    );

    // Get overtimes from that date
    final filtered = matchingReport.overtimes;

    emit(OverTimeReportDetailsState.loadReportDetailsList(matchingReport, date));
  }




  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}

