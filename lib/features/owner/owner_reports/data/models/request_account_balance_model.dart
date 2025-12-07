import 'package:freezed_annotation/freezed_annotation.dart';

part 'request_account_balance_model.freezed.dart';

part 'request_account_balance_model.g.dart';

@freezed
class RequestAccountBalanceModel with _$RequestAccountBalanceModel {
  factory RequestAccountBalanceModel({
    required int page,
    @JsonKey(name: 'per_page') required int perPage,

    required String fromDate,
    required String toDate,

    /// accNature: list of account nature IDs
    required List<int> accNature,

    /// When true -> levelNo, fromAccount, toAccount NOT required
    required bool generalLedger,
    required List<int> branchNos,

    /// Only required when generalLedger == false
    int? levelNo,
    String? fromAccount,
    String? toAccount,
    String? accountType,
  }) = _RequestAccountBalanceModel;

  factory RequestAccountBalanceModel.fromJson(Map<String, dynamic> json) =>
      _$RequestAccountBalanceModelFromJson(json);

  RequestAccountBalanceModel._() {
    // 🔥 STRICT RULES ENFORCED HERE
    if (!generalLedger) {
      assert(levelNo != null, 'levelNo is required when generalLedger = false');
      assert(
        fromAccount != null && fromAccount!.isNotEmpty,
        'fromAccount is required when generalLedger = false',
      );
      assert(
        toAccount != null && toAccount!.isNotEmpty,
        'toAccount is required when generalLedger = false',
      );
    }
  }

  /// Optional runtime validator
  void validate() {
    if (!generalLedger) {
      if (levelNo == null) {
        throw ArgumentError('levelNo is required when generalLedger = false');
      }
      if (fromAccount == null || fromAccount!.isEmpty) {
        throw ArgumentError(
          'fromAccount is required when generalLedger = false',
        );
      }
      if (toAccount == null || toAccount!.isEmpty) {
        throw ArgumentError('toAccount is required when generalLedger = false');
      }
    }
  }
}
