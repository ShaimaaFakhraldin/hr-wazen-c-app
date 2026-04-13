import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/financial_table_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/reports_first_record_model.dart';

part 'owner_credit_state.freezed.dart';

@freezed
abstract class OwnerCreditState with _$OwnerCreditState {
  const factory OwnerCreditState({
    @Default(false) bool creditStatisticLoading,
    @Default(false) bool isLoadingDocument,
    @Default(false) bool isRefreshing,
    @Default(false) bool isLoadingDocumentStatus,
    @Default(1) int page,
    @Default(true) bool hasMoreDocuments,
    DocumentModel? documentModel,
    CreditsRateModel? creditModel,
    String? error,
    String? success,
    String? reportsError,
    ReportsFirstRecordModel? firstRecordData,
    @Default(false) bool isFirstRecordLoading,
    String? financialError,
    FinancialTableModel? financialData,
    @Default(false) bool isFinancialLoading,
    FinancialTableModel? financialChartData,
    @Default(false) bool isFinancialChartLoading,
  @Default([]) List<DocumentModelData> allDocuments,
  @Default([]) List<DocumentModelData> searchDocuments,
    int? currentFilter,
  }) = _OwnerCreditState;
}
