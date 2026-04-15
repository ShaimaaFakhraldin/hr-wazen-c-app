import 'package:freezed_annotation/freezed_annotation.dart';

part 'all_requests.freezed.dart';

part 'all_requests.g.dart';

@freezed
abstract class AllRequests with _$AllRequests {
  const factory AllRequests({int? status, AllRequestsData? data}) =
      _AllRequests;

  factory AllRequests.fromJson(Map<String, dynamic> json) =>
      _$AllRequestsFromJson(json);
}

@freezed
abstract class AllRequestsData with _$AllRequestsData {
  const factory AllRequestsData({
    @JsonKey(name: 'pending_requests')
    AllRequestsDataPendingRequests? pendingRequests,
    @JsonKey(name: 'accepted_requests')
    AllRequestsDataAcceptedRequests? acceptedRequests,
    @JsonKey(name: 'rejected_requests')
    AllRequestsDataRejectedRequests? rejectedRequests,
  }) = _AllRequestsData;

  factory AllRequestsData.fromJson(Map<String, dynamic> json) =>
      _$AllRequestsDataFromJson(json);
}

@freezed
abstract class AllRequestsDataPendingRequests with _$AllRequestsDataPendingRequests {
  const factory AllRequestsDataPendingRequests({
    List<AllRequestsDataPendingRequestsData?>? data,
  }) = _AllRequestsDataPendingRequests;

  factory AllRequestsDataPendingRequests.fromJson(Map<String, dynamic> json) =>
      _$AllRequestsDataPendingRequestsFromJson(json);
}

@freezed
abstract class AllRequestsDataPendingRequestsData
    with _$AllRequestsDataPendingRequestsData {
  const factory AllRequestsDataPendingRequestsData({
    int? id,
    String? name,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_type') int? transactionType,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') dynamic repliedDate,
    @JsonKey(name: 'replied_time') dynamic repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,

  }) = _AllRequestsDataPendingRequestsData;

  factory AllRequestsDataPendingRequestsData.fromJson(
    Map<String, dynamic> json,
  ) => _$AllRequestsDataPendingRequestsDataFromJson(json);
}

@freezed
abstract class AllRequestsDataAcceptedRequests with _$AllRequestsDataAcceptedRequests {
  const factory AllRequestsDataAcceptedRequests({
    List<AllRequestsDataAcceptedRequestsData?>? data,
  }) = _AllRequestsDataAcceptedRequests;

  factory AllRequestsDataAcceptedRequests.fromJson(Map<String, dynamic> json) =>
      _$AllRequestsDataAcceptedRequestsFromJson(json);
}

@freezed
abstract class AllRequestsDataAcceptedRequestsData
    with _$AllRequestsDataAcceptedRequestsData {
  const factory AllRequestsDataAcceptedRequestsData({
    int? id,
    String? name,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_type') int? transactionType,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') String? repliedDate,
    @JsonKey(name: 'replied_time') String? repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,


  }) = _AllRequestsDataAcceptedRequestsData;

  factory AllRequestsDataAcceptedRequestsData.fromJson(
    Map<String, dynamic> json,
  ) => _$AllRequestsDataAcceptedRequestsDataFromJson(json);
}

@freezed
abstract class AllRequestsDataRejectedRequests with _$AllRequestsDataRejectedRequests {
  const factory AllRequestsDataRejectedRequests({
    List<AllRequestsDataRejectedRequestsData?>? data,
  }) = _AllRequestsDataRejectedRequests;

  factory AllRequestsDataRejectedRequests.fromJson(Map<String, dynamic> json) =>
      _$AllRequestsDataRejectedRequestsFromJson(json);
}

@freezed
abstract class AllRequestsDataRejectedRequestsData
    with _$AllRequestsDataRejectedRequestsData {
  const factory AllRequestsDataRejectedRequestsData({
    int? id,
    String? name,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_type') int? transactionType,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') String? repliedDate,
    @JsonKey(name: 'replied_time') String? repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _AllRequestsDataRejectedRequestsData;

  factory AllRequestsDataRejectedRequestsData.fromJson(
    Map<String, dynamic> json,
  ) => _$AllRequestsDataRejectedRequestsDataFromJson(json);
}
