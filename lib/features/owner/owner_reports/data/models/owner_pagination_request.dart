import 'package:freezed_annotation/freezed_annotation.dart';

part 'owner_pagination_request.freezed.dart';

part 'owner_pagination_request.g.dart';

@freezed
class OwnerPaginationRequest with _$OwnerPaginationRequest {
  const factory OwnerPaginationRequest({
    @Default(1) int page,
    @JsonKey(name: 'per_page') @Default(15) int perPage,
    @JsonKey(name: 'from_date') dynamic fromDate,
    @JsonKey(name: 'to_date') dynamic toDate,
    @JsonKey(name: 'is_approved') bool? isApproved,
  }) = _OwnerPaginationRequest;

  factory OwnerPaginationRequest.fromJson(Map<String, dynamic> json) =>
      _$OwnerPaginationRequestFromJson(json);
}
