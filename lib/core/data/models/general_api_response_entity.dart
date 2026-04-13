import 'package:freezed_annotation/freezed_annotation.dart';

part 'general_api_response_entity.freezed.dart';

part 'general_api_response_entity.g.dart';

@freezed
abstract class GeneralApiResponseEntity with _$GeneralApiResponseEntity {
  const factory GeneralApiResponseEntity({int? status, String? message}) =
      _GeneralApiResponseEntity;

  factory GeneralApiResponseEntity.fromJson(Map<String, dynamic> json) =>
      _$GeneralApiResponseEntityFromJson(json);
}
