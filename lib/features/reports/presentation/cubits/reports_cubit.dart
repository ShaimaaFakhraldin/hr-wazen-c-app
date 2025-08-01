import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/l10n/arb/app_localizations.dart';
import 'package:hr_wazen/features/reports/data/dummy/reports_sample_data.dart';
import 'package:hr_wazen/features/reports/presentation/cubits/reports_state.dart';
import 'package:injectable/injectable.dart';

@injectable
class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit() : super(const ReportsState.initial());
  String selectedItem = 'Attendance'; // Default


  // Future<void> loadDate() async {
  //   emit(ReportsState.loadDataList(ReportsData.getReportsData()));
  Future<void> fetchAttendance() async {
    emit(const ReportsState.loading());
    try {
      final data = await ReportsData.getReportsData();
      emit(ReportsState.attendanceLoaded(data));
    } catch (e) {
      emit(ReportsState.error('Failed to load attendance'));
    }
  }

  Future<void> fetchHolidays() async {
    emit(const ReportsState.loading());
    try {
      final data = await ReportsData.getReportsData();
      emit(ReportsState.holidaysLoaded(data));
    } catch (e) {
      emit(ReportsState.error('Failed to load holidays'));
    }
  }
  Future<void> fetchPermissions() async {
    emit(const ReportsState.loading());
    try {
      final data = await ReportsData.getReportsData();
      emit(ReportsState.holidaysLoaded(data));
    } catch (e) {
      emit(ReportsState.error('Failed to load holidays'));
    }
  }
  Future<void> fetchFiles() async {
    emit(const ReportsState.loading());
    try {
      final data = await ReportsData.getReportsData();
      emit(ReportsState.holidaysLoaded(data));
    } catch (e) {
      emit(ReportsState.error('Failed to load holidays'));
    }
  }
  Future<void> fetchFinance() async {
    emit(const ReportsState.loading());
    try {
      final data = await ReportsData.getReportsData();
      emit(ReportsState.holidaysLoaded(data));
    } catch (e) {
      emit(ReportsState.error('Failed to load holidays'));
    }
  }
  Future<void> fetchOverTime() async {
    emit(const ReportsState.loading());
    try {
      final data = await ReportsData.getReportsData();
      emit(ReportsState.holidaysLoaded(data));
    } catch (e) {
      emit(ReportsState.error('Failed to load holidays'));
    }
  }

  Future<void> fetchByItem(BuildContext context, String title) async {
    final l10n = context.l10n;
    final data = ReportsData.getReportsData();
    if (title == l10n.attendance) {
      emit(ReportsState.attendanceLoaded(data));
    } else if (title == l10n.holidays) {
      emit(ReportsState.holidaysLoaded(data));
    } else if (title == l10n.files) {
      emit(ReportsState.filesLoaded(data));
    } else if (title == l10n.finance) {
      emit(ReportsState.financeLoaded(data));
    } else if (title == l10n.overTime) {
      emit(ReportsState.overTimeLoaded(data));
    } else if (title == l10n.permissions) {
      emit(ReportsState.permissionsLoaded(data));
    }
  }
}

// Future<void> loadReports() async {
  //     final data = ReportsData.getReportsData();
  //     emit(ReportsState.loadDataList(
  //       data,'Attendance',
  //     ));
  //   }
  //
  // Future<void>  changeSelectedItem(String item) async {
  //     state.maybeWhen(
  //       loadDataList: (data, selectedItem) {
  //         emit(ReportsState.loadDataList(
  //           data,
  //            item,
  //         ));
  //       },
  //       orElse: () {},
  //     );
  //   }
 // }