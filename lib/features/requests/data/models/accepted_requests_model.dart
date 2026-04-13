import 'package:freezed_annotation/freezed_annotation.dart';

part 'accepted_requests_model.freezed.dart';

part 'accepted_requests_model.g.dart';

@freezed
abstract class AcceptedRequestsModel with _$AcceptedRequestsModel {
  const factory AcceptedRequestsModel({
    int? status,
    AcceptedRequestsModelData? data,
  }) = _AcceptedRequestsModel;

  factory AcceptedRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$AcceptedRequestsModelFromJson(json);
}

@freezed
abstract class AcceptedRequestsModelData with _$AcceptedRequestsModelData {
  const factory AcceptedRequestsModelData({
    @JsonKey(name: 'accepted_requests')
    AcceptedRequestsModelDataAcceptedRequests? acceptedRequests,
  }) = _AcceptedRequestsModelData;

  factory AcceptedRequestsModelData.fromJson(Map<String, dynamic> json) =>
      _$AcceptedRequestsModelDataFromJson(json);
}

@freezed
abstract class AcceptedRequestsModelDataAcceptedRequests
    with _$AcceptedRequestsModelDataAcceptedRequests {
  const factory AcceptedRequestsModelDataAcceptedRequests({
    AcceptedRequestsModelDataAcceptedRequestsPagination? pagination,
    List<AcceptedRequestsModelDataAcceptedRequestsData?>? data,
  }) = _AcceptedRequestsModelDataAcceptedRequests;

  factory AcceptedRequestsModelDataAcceptedRequests.fromJson(
    Map<String, dynamic> json,
  ) => _$AcceptedRequestsModelDataAcceptedRequestsFromJson(json);
}

@freezed
abstract class AcceptedRequestsModelDataAcceptedRequestsPagination
    with _$AcceptedRequestsModelDataAcceptedRequestsPagination {
  const factory AcceptedRequestsModelDataAcceptedRequestsPagination({
    int? total,
    int? pages,
    @JsonKey(name: 'current_page') int? currentPage,
    @JsonKey(name: 'next_page') dynamic nextPage,
    @JsonKey(name: 'prev_page') dynamic prevPage,
  }) = _AcceptedRequestsModelDataAcceptedRequestsPagination;

  factory AcceptedRequestsModelDataAcceptedRequestsPagination.fromJson(
    Map<String, dynamic> json,
  ) => _$AcceptedRequestsModelDataAcceptedRequestsPaginationFromJson(json);
}

@freezed
abstract class AcceptedRequestsModelDataAcceptedRequestsData
    with _$AcceptedRequestsModelDataAcceptedRequestsData {
  const factory AcceptedRequestsModelDataAcceptedRequestsData({
    int? id,
    String? name,
    @JsonKey(name: 'employee_no') int? employeeNo,
    @JsonKey(name: 'company_id') int? companyId,
    @JsonKey(name: 'company_no') int? companyNo,
    @JsonKey(name: 'transaction_type') int? transactionType,
    @JsonKey(name: 'type_name') String? typeName,
    @JsonKey(name: 'transaction_date') String? transactionDate,
    @JsonKey(name: 'note_ar') String? noteAr,
    @JsonKey(name: 'username_implement') String? usernameImplement,
    @JsonKey(name: 'request_progress') int? requestProgress,
    @JsonKey(name: 'request_progress_name') String? requestProgressName,
    @JsonKey(name: 'replied_date') String? repliedDate,
    @JsonKey(name: 'replied_time') String? repliedTime,
    @JsonKey(name: 'created_at') String? createdAt,
  }) = _AcceptedRequestsModelDataAcceptedRequestsData;

  factory AcceptedRequestsModelDataAcceptedRequestsData.fromJson(
    Map<String, dynamic> json,
  ) => _$AcceptedRequestsModelDataAcceptedRequestsDataFromJson(json);
}
