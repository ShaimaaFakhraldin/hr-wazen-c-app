import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_data_request.freezed.dart';
part 'dashboard_data_request.g.dart';

@freezed
class DashboardDataRequest with _$DashboardDataRequest {
  const factory DashboardDataRequest({
    required String fromDate,
    required String toDate,
  }) = _DashboardDataRequest;

  factory DashboardDataRequest.fromJson(Map<String, dynamic> json) =>
      _$DashboardDataRequestFromJson(json);
}
