import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_feeds_request.freezed.dart';
part 'dashboard_feeds_request.g.dart';

@freezed
class DashboardFeedsRequest with _$DashboardFeedsRequest {
  const factory DashboardFeedsRequest({
    @Default(true) @JsonKey(name: 'IsFeed') bool? isFeed,
    @Default(0) @JsonKey(name: 'PageNumber') int? pageNumber,
    @Default(50) @JsonKey(name: 'PageSize') int? pageSize,
  }) = _DashboardFeedsRequest;

  factory DashboardFeedsRequest.fromJson(Map<String, dynamic> json) =>
      _$DashboardFeedsRequestFromJson(json);
}
