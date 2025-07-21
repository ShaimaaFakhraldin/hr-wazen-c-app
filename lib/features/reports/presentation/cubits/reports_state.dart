import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';

part 'reports_state.freezed.dart';

@freezed
class ReportsState with _$ReportsState {
  const factory ReportsState.initial() = _Initial;

  const factory ReportsState.loadDataList(
      List<MonthAttendanceData> reportsData,String selectedItem) =
  _loadDataList;
  const factory ReportsState.loading() = _Loading;

}
