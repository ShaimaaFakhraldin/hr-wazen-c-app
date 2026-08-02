import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginated_response.freezed.dart';
part 'paginated_response.g.dart';

@Freezed(genericArgumentFactories: true)
abstract class PaginatedResponse<T> with _$PaginatedResponse<T> {
  factory PaginatedResponse({
    T? data,
    @Default(null) Map<String, dynamic>? summary,
    @Default(1) int currentPage,
    @Default(0) int endIndex,
    @Default(1) int endPage,
    @Default('') String message,
    @Default(10) int pageSize,
    @Default([]) List<int> pages,
    @Default(0) int startIndex,
    @Default(1) int startPage,
    @Default(false) bool success,
    @Default(0) int totalItems,
    @Default(0) int totalPages,
  }) = _PaginatedResponse;

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJson,
  ) =>
      _$PaginatedResponseFromJson(json, fromJson);
}
