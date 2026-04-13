import 'package:freezed_annotation/freezed_annotation.dart';

part 'add_general_alert_model.freezed.dart';

part 'add_general_alert_model.g.dart';

@freezed
abstract class AddGeneralAlertModel with _$AddGeneralAlertModel {
  const factory AddGeneralAlertModel({
    @JsonKey(name: 'event_name_ar') String? eventNameAr,
    @JsonKey(name: 'event_name_en') String? eventNameEn,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'event_type') int? eventType,
    String? description,
    List<int?>? employees,
    int? status,
  }) = _AddGeneralAlertModel;

  factory AddGeneralAlertModel.fromJson(Map<String, dynamic> json) =>
      _$AddGeneralAlertModelFromJson(json);
}
