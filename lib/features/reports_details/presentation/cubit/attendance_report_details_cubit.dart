import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:hr_wazen/core/eventbus/event_bus_manager.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports_details/data/model/attendence_details.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/domain/usecase/get_attendence_report_details_use_case.dart';
import 'package:hr_wazen/features/reports_details/domain/usecase/get_permission_report_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendance_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_state.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

@injectable
class AttendenceReportDetailsCubit extends Cubit<AttendenceReportDetailsState> {
  AttendenceReportDetailsCubit(this.getAttendenceReportDetailsUseCase)
      : super(const AttendenceReportDetailsState.initial()) {
    // 🔁 Listen to RefreshDetailsReportEvent
    _subscription = eventBus.on<RefreshDetailsReportEvent>().listen((event) {
      onDateSelected(event.date, withLoading: true);
    });
  }

  final GetAttendenceReportDetailsUseCase getAttendenceReportDetailsUseCase;

  late final StreamSubscription _subscription;
  List<AttendenceDetailsData> allReports = [];
  DateTime selectedDate = DateTime.now();

  Future<void> fetchReportDetails(int reportId, String date,{bool withLoading = false}) async {
    if (withLoading) {
      emit(const AttendenceReportDetailsState.loading());
    }
    try {
      DateTime newDate = DateFormat('yyyy-MM').parse(date);

      selectedDate=newDate;
      final result = await getAttendenceReportDetailsUseCase.execute(reportId, date);
      result.fold(
            (failure) => emit(
          AttendenceReportDetailsState.error(failure.message),
        ),
            (response) {
          allReports = response.data;
          _emitFilteredData(selectedDate);
        },
      );
    } catch (e) {
      emit(AttendenceReportDetailsState.error(e.toString()));
    }
  }

  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;
    _emitFilteredData(date);
  }
  void _emitFilteredData(DateTime date) {
    final currentDate = DateFormat('yyyy-MM-dd').format(date);

    final allAttendances = allReports.expand((r) => r.attendance).toList();

    final filtered = allAttendances
        .where((r) => r.date == currentDate)
        .toList();

    if (filtered.isEmpty) {
      emit(AttendenceReportDetailsState.loadReportDetailsList([], date));
    } else {
      emit(AttendenceReportDetailsState.loadReportDetailsList(filtered, date));
    }
  }


  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}

