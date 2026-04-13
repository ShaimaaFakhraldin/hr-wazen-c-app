import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_model.freezed.dart';

part 'document_model.g.dart';

@freezed
abstract class DocumentModel with _$DocumentModel {
  const factory DocumentModel({
    int? status,
    String? message,
  @Default([])  List<DocumentModelData?> data,
    DocumentModelPagination? pagination,
  }) = _DocumentModel;

  factory DocumentModel.fromJson(Map<String, dynamic> json) =>
      _$DocumentModelFromJson(json);
}

@freezed
abstract class DocumentModelData with _$DocumentModelData {
  const factory DocumentModelData({
    int? id,
    @JsonKey(name: 'document_type') String? documentType,
    @JsonKey(name: 'document_no') int? documentNo,
    @JsonKey(name: 'created_by') String? createdBy,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'is_approved') int? isApproved,
    @JsonKey(name: 'is_approved_name') String? isApprovedName,
    List<dynamic>? allApprovals,
  }) = _DocumentModelData;

  factory DocumentModelData.fromJson(Map<String, dynamic> json) =>
      _$DocumentModelDataFromJson(json);
}

@freezed
abstract class DocumentModelPagination with _$DocumentModelPagination {
  const factory DocumentModelPagination({
    @JsonKey(name: 'current_page') int? currentPage,
    @JsonKey(name: 'per_page') int? perPage,
    int? total,
    @JsonKey(name: 'last_page') int? lastPage,
    int? from,
    int? to,
    @JsonKey(name: 'has_more_pages') bool? hasMorePages,
    @JsonKey(name: 'prev_page_url') dynamic prevPageUrl,
    @JsonKey(name: 'next_page_url') int? nextPageUrl,
  }) = _DocumentModelPagination;

  factory DocumentModelPagination.fromJson(Map<String, dynamic> json) =>
      _$DocumentModelPaginationFromJson(json);
}
