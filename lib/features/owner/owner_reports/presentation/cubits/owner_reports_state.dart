part of 'owner_reports_cubit.dart';

@freezed
sealed class OwnerReportsState with _$OwnerReportsState {
  // ---------------------------------------------------------------------------
  // 🔰 Initial
  // ---------------------------------------------------------------------------
  const factory OwnerReportsState.initial() = _Initial;

  // ---------------------------------------------------------------------------
  // 🔵 Change Tab
  // ---------------------------------------------------------------------------
  const factory OwnerReportsState.tabChanged(int index) = _TabChanged;

  // ---------------------------------------------------------------------------
  // 📌 ACCOUNT BALANCES STATES
  // ---------------------------------------------------------------------------
  const factory OwnerReportsState.accountBalancesLoading() =
      _AccountBalancesLoading;

  const factory OwnerReportsState.accountBalancesLoaded(
    PaginatedResponse<List<AccountBalanceModel>> data,
  ) = _AccountBalancesLoaded;

  const factory OwnerReportsState.accountBalancesEmpty() =
      _AccountBalancesEmpty;

  const factory OwnerReportsState.salesFilterEmpty() = _SalesFilterEmpty;

  const factory OwnerReportsState.accountBalancesFilterEmpty() =
      _AccountBalancesFilterEmpty;

  const factory OwnerReportsState.accountStatementFilterEmpty() =
      _accountStatementFilterEmpty;
  const factory OwnerReportsState.accountBalancesError(
    AppExceptions error,
  ) = _AccountBalancesError;

  // --- Account Balances Filters ---
  const factory OwnerReportsState.accountBalancesFilterLoading() =
      _AccountBalancesFilterLoading;

  const factory OwnerReportsState.accountBalancesFilterLoaded(
    FilterAccountBalanceModel filter,
  ) = _AccountBalancesFilterLoaded;

  const factory OwnerReportsState.accountBalancesFilterError(
    AppExceptions error,
  ) = _AccountBalancesFilterError;

  // ---------------------------------------------------------------------------
  // 📌 ACCOUNT STATEMENT STATES
  // ---------------------------------------------------------------------------
  const factory OwnerReportsState.accountStatementLoading() =
      _AccountStatementLoading;

  const factory OwnerReportsState.accountStatementLoaded(
    PaginatedResponse<List<AccountStatementModel>> data,
  ) = _AccountStatementLoaded;

  const factory OwnerReportsState.accountStatementEmpty() =
      _AccountStatementEmpty;

  const factory OwnerReportsState.accountStatementError(
    AppExceptions error,
  ) = _AccountStatementError;

  // --- Account Statement Filters ---
  const factory OwnerReportsState.accountStatementFilterLoading() =
      _AccountStatementFilterLoading;

  const factory OwnerReportsState.accountStatementFilterLoaded(
    FilterAccountStatementModel filter,
  ) = _AccountStatementFilterLoaded;

  const factory OwnerReportsState.accountStatementFilterError(
    AppExceptions error,
  ) = _AccountStatementFilterError;

  // ---------------------------------------------------------------------------
  // 📌 SALES STATES
  // ---------------------------------------------------------------------------
  const factory OwnerReportsState.salesLoading() = _SalesLoading;

  const factory OwnerReportsState.salesLoaded(
    PaginatedResponse<List<SalesModel>> data,
    SalesSummaryModel? salesSummary,
  ) = _SalesLoaded;

  const factory OwnerReportsState.salesEmpty() = _SalesEmpty;

  const factory OwnerReportsState.salesError(
    AppExceptions error,
  ) = _SalesError;

  // --- Sales Filters ---
  const factory OwnerReportsState.salesFilterLoading() = _SalesFilterLoading;

  const factory OwnerReportsState.salesFilterLoaded(
    FilterSalesModel filter,
  ) = _SalesFilterLoaded;

  const factory OwnerReportsState.salesFilterError(
    AppExceptions error,
  ) = _SalesFilterError;



  // ---------------------------------------------------------------------------
  // 📌 Credit Screen State
  // ---------------------------------------------------------------------------
  const factory OwnerReportsState.creditStatisticLoading() = _CreditStatisticLoading;
  const factory OwnerReportsState.creditStatisticLoaded(
      CreditsRateModel creditModel,
      ) = _CreditStatisticLoaded;

  const factory OwnerReportsState.creditStatisticError(
      AppExceptions error,
      ) = _CreditStatisticError;


  const factory OwnerReportsState.getDocumentLoading() =
  _GetDocumentLoading;

  const factory OwnerReportsState.getDocumentLoaded(
      DocumentModel data,
      ) = _GetDocumentLoaded;

  // ---------------------------------------------------------------------------
  // 📌 Saved Report Filters
  // ---------------------------------------------------------------------------
  const factory OwnerReportsState.savedReportFiltersLoaded(
    List<SavedReportFilterModel> savedReportFilters,
  ) = _SavedReportFiltersLoaded;
}
