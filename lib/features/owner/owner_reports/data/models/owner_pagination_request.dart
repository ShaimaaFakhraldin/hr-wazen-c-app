import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'owner_pagination_request.freezed.dart';
part 'owner_pagination_request.g.dart';

String _formatDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

@freezed
abstract class OwnerPaginationRequest with _$OwnerPaginationRequest {
  const factory OwnerPaginationRequest({
    @JsonKey(name: 'page') @Default(1) int page,
    @JsonKey(name: 'per_page') int? perPage,
    @JsonKey(name: 'from_date') dynamic fromDate,
    @JsonKey(name: 'to_date') dynamic toDate,
    @JsonKey(name: 'is_approved') int? isApproved,
  }) = _OwnerPaginationRequest;

  factory OwnerPaginationRequest.fromJson(Map<String, dynamic> json) =>
      _$OwnerPaginationRequestFromJson(json);

  /// Factory for default values
  factory OwnerPaginationRequest.createDefault({
    int page = 1,
    int perPage = 10,
    dynamic fromDate,
    dynamic toDate,
    int? isApproved,
  }) {
    final now = DateTime.now();
    return OwnerPaginationRequest(
      page: page,
      perPage: perPage,
      fromDate: fromDate ?? _formatDate(now.subtract(const Duration(days: 30))),
      toDate: toDate ?? _formatDate(now),
      isApproved: isApproved ?? 0,
    );
  }
}
