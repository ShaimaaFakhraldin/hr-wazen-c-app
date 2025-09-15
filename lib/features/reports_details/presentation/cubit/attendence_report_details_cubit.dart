import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:hr_wazen/features/reports_details/data/model/permission_details.dart';
import 'package:hr_wazen/features/reports_details/domain/usecase/get_permission_report_details.dart';
import 'package:injectable/injectable.dart';
import 'package:hr_wazen/core/eventbus/event_bus_manager.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendence_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/dummy/details_data.dart';
import 'package:intl/intl.dart';

@injectable
class AttendenceReportDetailsCubit extends Cubit<AttendenceReportDetailsState> {
  AttendenceReportDetailsCubit(this.getPermissionReportDetailsUseCase)
      : super(const AttendenceReportDetailsState.initial()) {
    // 🔁 Listen to RefreshDetailsReportEvent
    _subscription = eventBus.on<RefreshDetailsReportEvent>().listen((event) {
      onDateSelected(event.date, withLoading: true);
    });
  }

  final GetPermissionReportDetailsUseCase getPermissionReportDetailsUseCase;

  late final StreamSubscription _subscription;
  List<PermissionDetailsData> allReports = [];
  DateTime selectedDate = DateTime.now();





  Future<void> fetchReportDetails(int reportId, String date,{bool withLoading = false}) async {
    if (withLoading) {
      emit(const AttendenceReportDetailsState.loading());
    }

    try {
      final result = await getPermissionReportDetailsUseCase.execute(reportId, date);
      result.fold(
            (failure) => emit(
          AttendenceReportDetailsState.error(failure.message),
        ),
            (response) {
          allReports = response.data;
          // final currentDate = selectedDate.toIso8601String().split("T").first;
          // final filtered = currentDate.isEmpty
          //     ? allReports
          //     : allReports.where((r) => r.transactionDate == currentDate).toList();
          // emit(AttendenceReportDetailsState.loadReportDetailsList(filtered, selectedDate));
          _emitFilteredData(selectedDate);
        },
      );
    } catch (e) {
      emit(AttendenceReportDetailsState.error(e.toString()));
    }
  }

  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;
    final formattedDate = DateFormat('yyyy-MM').format(selectedDate);
    // If loading is requested, fetch from API
    if (withLoading) {
      await fetchReportDetails(
        2, // replace with your actual reportId
        formattedDate,
        withLoading: true,
      );
      return;
    }

    _emitFilteredData(date);
  }
  void _emitFilteredData(DateTime date) {
    final currentDate = date.toIso8601String().split("T").first;
    final filtered = allReports
        .where((r) => r.transactionDate == currentDate)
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

