import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';

part 'request_account_balance_model.freezed.dart';
part 'request_account_balance_model.g.dart';

String _formatDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

@freezed
abstract class RequestAccountBalanceModel with _$RequestAccountBalanceModel {
  factory RequestAccountBalanceModel({
    @JsonKey(name: 'page') @Default(1) int page,
    @JsonKey(name: 'per_page') @Default(10) int perPage,

    @Default('') String fromDate,
    @Default('') String toDate,

    @Default([]) List<int?> accNature,
    @Default(true) bool generalLedger,
    @Default([]) List<int?> branchNos,

    int? levelNo,
    int? fromAccount,
    int? toAccount,
    int? accountType,
  }) = _RequestAccountBalanceModel;

  factory RequestAccountBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$RequestAccountBalanceModelFromJson(json);

  // ---------------------------------------------------------------------------
  // 🧪 MOCK CONSTRUCTOR (for testing/demo)
  // ---------------------------------------------------------------------------
  factory RequestAccountBalanceModel.mock({
    int page = 1,
    int perPage = 10,
    bool generalLedger = true,
    int? levelNo,
    int? fromAccount,
    int? toAccount,
    List<int>? accNature,
    List<int>? branchNos,
    int? accountType,
    String? fromDate,
    String? toDate,
  }) {
    final now = DateTime.now();

    return RequestAccountBalanceModel(
      page: page,
      perPage: perPage,
      generalLedger: generalLedger,
      levelNo: levelNo,
      fromAccount: fromAccount,
      toAccount: toAccount,
      accNature: accNature ?? [],
      branchNos: branchNos ?? [1],
      accountType: accountType,
      fromDate: fromDate ?? _formatDate(now.subtract(const Duration(days: 30))),
      toDate: toDate ?? _formatDate(now),
    );
  }

  // ---------------------------------------------------------------------------
  // ⭐ CREATE DEFAULT (initial request for API)
  // ---------------------------------------------------------------------------
  factory RequestAccountBalanceModel.createDefault({
    int page = 1,
    int perPage = 10,
    bool generalLedger = true,
    List<int>? branchNos,
    String? fromDate,
    String? toDate,
  }) {
    final now = DateTime.now();

    return RequestAccountBalanceModel(
      page: page,
      perPage: perPage,
      levelNo: 1,
      generalLedger: generalLedger,
      branchNos: branchNos ?? [],
      fromDate: fromDate ?? _formatDate(now.subtract(const Duration(days: 60))),
      toDate: toDate ?? _formatDate(now),
    );
  }
}
