import 'package:freezed_annotation/freezed_annotation.dart';

part 'rejected_requests_model.freezed.dart';

part 'rejected_requests_model.g.dart';

@freezed
abstract class RejectedRequestsModel with _$RejectedRequestsModel {
  const factory RejectedRequestsModel({
    int? status,
    RejectedRequestsModelData? data,
  }) = _RejectedRequestsModel;

  factory RejectedRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$RejectedRequestsModelFromJson(json);
}

@freezed
abstract class RejectedRequestsModelData with _$RejectedRequestsModelData {
  const factory RejectedRequestsModelData({
    @JsonKey(name: 'rejected_requests')
    RejectedRequestsModelDataRejectedRequests? rejectedRequests,
  }) = _RejectedRequestsModelData;

  factory RejectedRequestsModelData.fromJson(Map<String, dynamic> json) =>
      _$RejectedRequestsModelDataFromJson(json);
}

@freezed
abstract class RejectedRequestsModelDataRejectedRequests
    with _$RejectedRequestsModelDataRejectedRequests {
  const factory RejectedRequestsModelDataRejectedRequests({
    RejectedRequestsModelDataRejectedRequestsPagination? pagination,
    List<RejectedRequestsModelDataRejectedRequestsData?>? data,
  }) = _RejectedRequestsModelDataRejectedRequests;

  factory RejectedRequestsModelDataRejectedRequests.fromJson(
    Map<String, dynamic> json,
  ) => _$RejectedRequestsModelDataRejectedRequestsFromJson(json);
}

@freezed
abstract class RejectedRequestsModelDataRejectedRequestsPagination
    with _$RejectedRequestsModelDataRejectedRequestsPagination {
  const factory RejectedRequestsModelDataRejectedRequestsPagination({
    int? total,
    int? pages,
    @JsonKey(name: 'current_page') int? currentPage,
  }) = _RejectedRequestsModelDataRejectedRequestsPagination;

  factory RejectedRequestsModelDataRejectedRequestsPagination.fromJson(
    Map<String, dynamic> json,
  ) => _$RejectedRequestsModelDataRejectedRequestsPaginationFromJson(json);
}

@freezed
abstract class RejectedRequestsModelDataRejectedRequestsData
    with _$RejectedRequestsModelDataRejectedRequestsData {
  const factory RejectedRequestsModelDataRejectedRequestsData({
    int? id,
    String? name,
    @JsonKey(name: 'employee_no') int? employeeNo,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    @JsonKey(name: 'transaction_type') int? transactionType,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'admin_manager') dynamic adminManager,
    @JsonKey(name: 'note_ar') String? noteAr,
    @JsonKey(name: 'username_implement') String? usernameImplement,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') String? repliedDate,
    @JsonKey(name: 'replied_time') String? repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _RejectedRequestsModelDataRejectedRequestsData;

  factory RejectedRequestsModelDataRejectedRequestsData.fromJson(
    Map<String, dynamic> json,
  ) => _$RejectedRequestsModelDataRejectedRequestsDataFromJson(json);
}
