import 'dart:ui';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/utilities/helper.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';

part 'permission_details.freezed.dart';

part 'permission_details.g.dart';

@freezed
class PermissionDetails with _$PermissionDetails {
  const factory PermissionDetails({
    int? status,
    @Default([]) List<PermissionDetailsData> data,
  }) = _PermissionDetails;

  factory PermissionDetails.fromJson(Map<String, dynamic> json) =>
      _$PermissionDetailsFromJson(json);
}

@freezed
class PermissionDetailsData with _$PermissionDetailsData {
  const factory PermissionDetailsData({
    int? id,
    String? name,
    @JsonKey(name: 'employee_no') int? employeeNo,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    int? type,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'transaction_type') int? transactionType,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') dynamic endDate,
    @JsonKey(name: 'start_time') String? startTime,
    @JsonKey(name: 'end_time') String? endTime,
    @JsonKey(name: 'note_ar') String? noteAr,
    @JsonKey(name: 'username_implement') dynamic usernameImplement,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') dynamic repliedDate,
    @JsonKey(name: 'replied_time') dynamic repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _PermissionDetailsData;

  factory PermissionDetailsData.dummy() {
    return const PermissionDetailsData(
      id: 0,
      name: '',
      typeName: '',
      startTime: '',
      endTime: '',
      noteAr: '',
      transactionDate: '',
    );
  }
  static List<Map<String, dynamic>> getEventsMap(List<PermissionDetailsData> permissionModel) {
    final eventsList = <Map<String, dynamic>>[];
    for (final task in permissionModel) {
      eventsList.add(task.toJson());
    }
    return eventsList;
  }
  static List<Color> getStatusColorList(List<PermissionDetailsData> permissionModel) {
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
  factory PermissionDetailsData.fromJson(Map<String, dynamic> json) =>
      _$PermissionDetailsDataFromJson(json);
}
