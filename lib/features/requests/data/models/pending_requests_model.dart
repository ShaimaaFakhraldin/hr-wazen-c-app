import 'package:freezed_annotation/freezed_annotation.dart';

part 'pending_requests_model.freezed.dart';

part 'pending_requests_model.g.dart';

@freezed
abstract class PendingRequestsModel with _$PendingRequestsModel {
  const factory PendingRequestsModel({
    int? status,
    PendingRequestsModelData? data,
  }) = _PendingRequestsModel;

  factory PendingRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$PendingRequestsModelFromJson(json);
}

@freezed
abstract class PendingRequestsModelData with _$PendingRequestsModelData {
  const factory PendingRequestsModelData({
    @JsonKey(name: 'pending_requests')
    PendingRequestsModelDataPendingRequests? pendingRequests,
  }) = _PendingRequestsModelData;

  factory PendingRequestsModelData.fromJson(Map<String, dynamic> json) =>
      _$PendingRequestsModelDataFromJson(json);
}

@freezed
abstract class PendingRequestsModelDataPendingRequests
    with _$PendingRequestsModelDataPendingRequests {
  const factory PendingRequestsModelDataPendingRequests({
    PendingRequestsModelDataPendingRequestsPagination? pagination,
    List<PendingRequestsModelDataPendingRequestsData?>? data,
  }) = _PendingRequestsModelDataPendingRequests;

  factory PendingRequestsModelDataPendingRequests.fromJson(
    Map<String, dynamic> json,
  ) => _$PendingRequestsModelDataPendingRequestsFromJson(json);
}

@freezed
abstract class PendingRequestsModelDataPendingRequestsPagination
    with _$PendingRequestsModelDataPendingRequestsPagination {
  const factory PendingRequestsModelDataPendingRequestsPagination({
    int? total,
    int? pages,
    @JsonKey(name: 'current_page') int? currentPage,
    @JsonKey(name: 'next_page') int? nextPage,
    @JsonKey(name: 'prev_page') int? prevPage,
  }) = _PendingRequestsModelDataPendingRequestsPagination;

  factory PendingRequestsModelDataPendingRequestsPagination.fromJson(
    Map<String, dynamic> json,
  ) => _$PendingRequestsModelDataPendingRequestsPaginationFromJson(json);
}

@freezed
abstract class PendingRequestsModelDataPendingRequestsData
    with _$PendingRequestsModelDataPendingRequestsData {
  const factory PendingRequestsModelDataPendingRequestsData({
    int? id,
    String? name,
    @JsonKey(name: 'employee_no') int? employeeNo,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'transaction_type') int? transactionType,
    @JsonKey(name: 'start_date') String? startDate,
    @JsonKey(name: 'end_date') String? endDate,
    @JsonKey(name: 'start_time') String? startTime,
    @JsonKey(name: 'end_time') String? endTime,
    @JsonKey(name: 'note_ar') String? noteAr,
    @JsonKey(name: 'username_implement') dynamic usernameImplement,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _PendingRequestsModelDataPendingRequestsData;

  factory PendingRequestsModelDataPendingRequestsData.fromJson(
    Map<String, dynamic> json,
  ) => _$PendingRequestsModelDataPendingRequestsDataFromJson(json);
}
