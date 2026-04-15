import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/gen/assets.gen.dart';

part 'events_model.freezed.dart';

part 'events_model.g.dart';

@freezed
abstract class EventsModel with _$EventsModel {
  const factory EventsModel({
    int? id,
    // @JsonKey(name: 'isSeen') @Default(false) bool isSeen,
    @JsonKey(name: 'event_name') String? eventName,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'event_type') String? eventType,
    String? description,
    @JsonKey(name: 'see_it') @Default(false) bool seeIt,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _EventsModel;

  factory EventsModel.fromJson(Map<String, dynamic> json) =>
      _$EventsModelFromJson(json);

  factory EventsModel.mock() {
    return EventsModel.fromJson({
      'id': 10,
      'event_name': 'خبر رباعى الابعاد',
      'start_date': '2025-10-03',
      'end_date': '',
      'event_type': 'اخبار',
      'description':
          'سائق تاكسي مصري يعيد الركاب إلى نفس المكان بعد ساعة… لأن "العداد وقف"\n\nفي القاهرة سنة 2018، استقل راكبان تاكسي من وسط البلد متجهين إلى مدينة نصر. وبعد ساعة من اللف والدوران الغريب، اكتشفوا أن السائق رجع بيهم لنفس المكان اللي ركبوا منه!\nولما سألوه ليه عمل كده، قال بمنتهى الجدية:\n\n"العداد وقف عند رقم مش عاجبني، فقلت أرجّعه يدور تاني يمكن يتحرك!"\n\n',
      'see_it': true,
      'created_at': '2025-10-08T12:40:07.000000Z',
    });
  }
}
