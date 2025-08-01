import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';

part 'reports_state.freezed.dart';

@freezed
class ReportsState with _$ReportsState {
  const factory ReportsState.initial() = _Initial;

  // const factory ReportsState.loadDataList(
  //     List<MonthAttendanceData> reportsData,String selectedItem) =
  // _loadDataList;
  const factory ReportsState.loading() = _Loading;
  const factory ReportsState.attendanceLoaded(List<MonthAttendanceData> data) = _AttendanceLoaded;
  const factory ReportsState.holidaysLoaded(List<MonthAttendanceData> data) = _HolidaysLoaded;
  const factory ReportsState.permissionsLoaded(List<MonthAttendanceData> data) = _PermissionsLoaded;
  const factory ReportsState.filesLoaded(List<MonthAttendanceData> data) = _FilesLoaded;
  const factory ReportsState.financeLoaded(List<MonthAttendanceData> data) = _FinanceLoaded;
  const factory ReportsState.overTimeLoaded(List<MonthAttendanceData> data) = _OverTimeLoaded;

  const factory ReportsState.error(String message) = _Error;

}
