import 'dart:ui';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'holiday_details.freezed.dart';

part 'holiday_details.g.dart';

@freezed
class HolidayDetails with _$HolidayDetails {
  const factory HolidayDetails({
    int? status,
    @Default([])  List<HolidayDetailsData> data,
  }) = _HolidayDetails;

  factory HolidayDetails.fromJson(Map<String, dynamic> json) =>
      _$HolidayDetailsFromJson(json);
}

@freezed
class HolidayDetailsData with _$HolidayDetailsData {
  const factory HolidayDetailsData({
    int? id,
    String? name,
    @JsonKey(name: 'employee_no') int? employeeNo,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    @JsonKey(name: 'transaction_type') int? transactionType,
    int? type,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'vacation_request_date') String? vacationRequestDate,
    @JsonKey(name: 'vacation_start_date') String? vacationStartDate,
    @JsonKey(name: 'vacation_end_date') String? vacationEndDate,
    @JsonKey(name: 'vacation_return_date') String? vacationReturnDate,
    @JsonKey(name: 'vacation_period') int? vacationPeriod,
    @JsonKey(name: 'vacation_balance_deducted') int? vacationBalanceDeducted,
    @JsonKey(name: 'admin_manager') dynamic adminManager,
    @JsonKey(name: 'note_ar') String? noteAr,
    @JsonKey(name: 'username_implement') dynamic usernameImplement,
    @JsonKey(name: 'vacation_address') dynamic vacationAddress,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') dynamic repliedDate,
    @JsonKey(name: 'replied_time') dynamic repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _HolidayDetailsData;

  factory HolidayDetailsData.fromJson(Map<String, dynamic> json) =>
      _$HolidayDetailsDataFromJson(json);
  static List<Map<String, dynamic>> getEventsMap(List<HolidayDetailsData> permissionModel) {
    final eventsList = <Map<String, dynamic>>[];
    for (final task in permissionModel) {
      eventsList.add(task.toJson());
    }
    return eventsList;
  }
  static List<Color> getStatusColorList(List<HolidayDetailsData> permissionModel) {
    var colors = <Color>[];

    if (permissionModel.isNotEmpty) {
      colors = const [
        Color(0xFFE65100),
        Color(0xFF3D54AD),
        Color(0xFF1B5E20),
        Color(0xFFB71C1C),
        Color(0xFFCCCCCC),
      ];
    } else {
      colors = const [
        Color(0xFFE65100),
        Color(0xFF3D54AD),
        Color(0xFF1B5E20),
        Color(0xFFB71C1C),
        Color(0xFFCCCCCC),
      ];
    }
    return colors;
  }
}

