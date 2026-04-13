import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_general_alert_model.freezed.dart';

part 'get_general_alert_model.g.dart';

@freezed
abstract class GetGeneralAlertModel with _$GetGeneralAlertModel {
  const factory GetGeneralAlertModel({
    int? status,
    GetGeneralAlertModelData? data,
  }) = _GetGeneralAlertModel;

  factory GetGeneralAlertModel.fromJson(Map<String, dynamic> json) =>
      _$GetGeneralAlertModelFromJson(json);
}

@freezed
abstract class GetGeneralAlertModelData with _$GetGeneralAlertModelData {
  const factory GetGeneralAlertModelData({
    @Default([])  List<GetGeneralAlertModelDataEventType?> eventType,
  @Default([]) List<GetGeneralAlertModelDataEmployees?> employees,
  }) = _GetGeneralAlertModelData;

  factory GetGeneralAlertModelData.fromJson(Map<String, dynamic> json) =>
      _$GetGeneralAlertModelDataFromJson(json);
}

@freezed
abstract class GetGeneralAlertModelDataEventType
    with _$GetGeneralAlertModelDataEventType {
  const factory GetGeneralAlertModelDataEventType({
    int? id,
    String? name,
  }) = _GetGeneralAlertModelDataEventType;

  factory GetGeneralAlertModelDataEventType.fromJson(
    Map<String, dynamic> json,
  ) => _$GetGeneralAlertModelDataEventTypeFromJson(json);
}

@freezed
abstract class GetGeneralAlertModelDataEmployees
    with _$GetGeneralAlertModelDataEmployees {
  const factory GetGeneralAlertModelDataEmployees({
    int? id,
    @JsonKey(name: 'employee_no') int? employeeNo,
    @JsonKey(name: 'employee_name_ar') String? employeeNameAr,
  }) = _GetGeneralAlertModelDataEmployees;

  factory GetGeneralAlertModelDataEmployees.fromJson(
    Map<String, dynamic> json,
  ) => _$GetGeneralAlertModelDataEmployeesFromJson(json);
}
