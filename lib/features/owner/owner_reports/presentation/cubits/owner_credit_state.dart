part of 'owner_credit_cubit.dart';

@freezed
class OwnerCreditState with _$OwnerCreditState {
  const factory OwnerCreditState({
    @Default(false) bool creditStatisticLoading,
    @Default(false) bool isLoadingDocument,
    @Default(false) bool isRefreshing,
    @Default(1) int page,
    @Default(true) bool hasMoreDocuments,
    DocumentModel? documentModel,
    CreditsRateModel? creditModel,
    String? error,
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
