import 'package:freezed_annotation/freezed_annotation.dart';

part 'general_api_response_entity.freezed.dart';

part 'general_api_response_entity.g.dart';

@freezed
class GeneralApiResponseEntity with _$GeneralApiResponseEntity {
  const factory GeneralApiResponseEntity({int? status, String? messages}) =
      _GeneralApiResponseEntity;

  factory GeneralApiResponseEntity.fromJson(Map<String, dynamic> json) =>
      _$GeneralApiResponseEntityFromJson(json);
}
