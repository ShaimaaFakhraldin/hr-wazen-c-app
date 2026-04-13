import 'package:freezed_annotation/freezed_annotation.dart';

part 'my_paginated_requests_data.freezed.dart';
part 'my_paginated_requests_data.g.dart';

@freezed
abstract class MyPaginatedRequestsData with _$MyPaginatedRequestsData {
  const factory MyPaginatedRequestsData({
    @Default('') @JsonKey(name: 'request_type') String? requestType,
    @Default(1) @JsonKey(name: 'page_number') int? pageNumber,
    @Default(50) @JsonKey(name: 'per_page') int? pageSize,
  }) = _MyPaginatedRequestsData;

  factory MyPaginatedRequestsData.fromJson(Map<String, dynamic> json) =>
      _$MyPaginatedRequestsDataFromJson(json);
}
