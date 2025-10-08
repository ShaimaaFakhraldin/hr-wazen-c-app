import 'package:freezed_annotation/freezed_annotation.dart';

part 'events_model.freezed.dart';

part 'events_model.g.dart';

@freezed
class EventsModel with _$EventsModel {
  const factory EventsModel({
    int? id,
    @JsonKey(name: 'event_name') String? eventName,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'event_type') String? eventType,
    String? description,
    @JsonKey(name: 'see_it') bool? seeIt,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _EventsModel;

  factory EventsModel.fromJson(Map<String, dynamic> json) =>
      _$EventsModelFromJson(json);
}
