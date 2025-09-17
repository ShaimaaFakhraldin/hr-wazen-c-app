import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_entity.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';

part 'reports_state.freezed.dart';

@freezed
class ReportsState with _$ReportsState {
  const factory ReportsState.initial() = _Initial;

  // const factory ReportsState.loadDataList(
  //     List<MonthAttendanceData> reportsData,String selectedItem) =
  // _loadDataList;
  const factory ReportsState.loading() = _Loading;
  const factory ReportsState.attendanceLoaded(List<ReportsDataDataEntity> data) = _AttendanceLoaded;
  const factory ReportsState.holidaysLoaded(List<ReportsDataDataEntity> data) = _HolidaysLoaded;
  const factory ReportsState.permissionsLoaded(List<ReportsDataDataEntity> data) = _PermissionsLoaded;
  const factory ReportsState.filesLoaded(List<ReportsDataDataEntity> data) = _FilesLoaded;
  const factory ReportsState.financeLoaded(List<ReportsDataDataEntity> data) = _FinanceLoaded;
  const factory ReportsState.overTimeLoaded(List<ReportsDataDataEntity> data) = _OverTimeLoaded;

  const factory ReportsState.error(String message) = _Error;

}
