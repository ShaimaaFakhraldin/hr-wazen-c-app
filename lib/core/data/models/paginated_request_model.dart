import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginated_request_model.freezed.dart';
part 'paginated_request_model.g.dart';

@freezed
abstract class PaginatedRequestModel with _$PaginatedRequestModel {
  @JsonSerializable(includeIfNull: false)
  factory PaginatedRequestModel({
    @JsonKey(name: 'PageNumber') @Default(1) int pageNumber,
    @JsonKey(name: 'PageSize') @Default(10) int pageSize,
    @JsonKey(name: 'q') String? query,
  }) = _PaginatedRequestModel;

  factory PaginatedRequestModel.fromJson(Map<String, dynamic> json) =>
      _$PaginatedRequestModelFromJson(json);
}
