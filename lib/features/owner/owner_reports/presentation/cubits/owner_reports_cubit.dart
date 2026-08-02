import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

part 'owner_reports_state.dart';
part 'owner_reports_cubit.freezed.dart';

/// Remembers the last values picked in [SalesFilterPage] so reopening the
/// filter sheet shows what was there before, instead of a blank form.
class SalesFilterSelection {
  DateTime? startDate;
  DateTime? endDate;
  FilterChooseModel? customer;
  FilterChooseModel? salesman;
  FilterChooseModel? sort;
  FilterChooseModel? paymentMethod;
  List<FilterChooseModel> branches = [];
}

/// Remembers the last values picked in [AccountBalanceReportFilterPage].
class AccountBalanceFilterSelection {
  DateTime? startDate;
  DateTime? endDate;
  bool generalLedger = true;
  FilterChooseModel? level;
  FilterChooseModel? account;
  FilterChooseModel? fromAccount;
  FilterChooseModel? toAccount;
  FilterChooseModel? accountType;
  List<FilterChooseModel> accNature = [];
  List<FilterChooseModel> branches = [];
}

/// Remembers the last values picked in [AccountStatementReportFilter].
class AccountStatementFilterSelection {
  DateTime? startDate;
  DateTime? endDate;
  bool hideBeginningBalance = false;
  FilterChooseModel? account;
  FilterChooseModel? costCenter;
  List<FilterChooseModel> analyticAccounts = [];
  List<FilterChooseModel> branches = [];
}

@injectable
class OwnerReportsCubit extends Cubit<OwnerReportsState> {
  OwnerReportsCubit(
    this._getAccountBalancesListUseCase,
    this._getAccountBalancesFilterUseCase,
    this._getAccountStatementListUseCase,
    this._getAccountStatementFilterUseCase,
    this._getSalesListUseCase,
    this._getSalesFilterUseCase,
    this._getCreditsStatitsticsUseCase,
    this._getDocumentUseCase,
    this._localStorage,
  ) : super(const OwnerReportsState.initial()) {
    accountBalancesPagingController =
        PagingController<int, AccountBalanceModel>(
      getNextPageKey: (state) {
        if (state.pages == null) return 1;
        final last = state.pages!.last;
        return last.length < 10 ? null : state.pages!.length + 1;
      },
      fetchPage: (pageKey) async {
        if (pageKey == 1) {
          emit(const OwnerReportsState.accountBalancesLoading());
        }
        final response = await _getAccountBalancesListUseCase.execute(
          requestAccountBalanceModel.copyWith(page: pageKey),
        );
        return response.fold(
          (failure) {
            emit(OwnerReportsState.accountBalancesError(failure));
            throw Exception(failure.message);
          },
          (data) {
            final items = data.data ?? [];
            if (items.isEmpty) {
              if (pageKey == 1) emit(const OwnerReportsState.accountBalancesEmpty());
              return items;
            }
            emit(OwnerReportsState.accountBalancesLoaded(data));
            return items;
          },
        );
      },
    );

    accountStatementPagingController =
        PagingController<int, AccountStatementModel>(
      getNextPageKey: (state) {
        if (state.pages == null) return 1;
        final last = state.pages!.last;
        return last.length < 10 ? null : state.pages!.length + 1;
      },
      fetchPage: (pageKey) async {
        if (pageKey == 1) {
          emit(const OwnerReportsState.accountStatementLoading());
        }
        final response = await _getAccountStatementListUseCase.execute(
          requestAccountStatementModel.copyWith(page: pageKey),
        );
        return response.fold(
          (failure) {
            emit(OwnerReportsState.accountStatementError(failure));
            throw Exception(failure.message);
          },
          (data) {
            final items = data.data ?? [];
            if (items.isEmpty) {
              if (pageKey == 1) emit(const OwnerReportsState.accountStatementEmpty());
              return items;
            }
            emit(OwnerReportsState.accountStatementLoaded(data));
            return items;
          },
        );
      },
    );

    salesPagingController = PagingController<int, SalesModel>(
      getNextPageKey: (state) {
        if (state.pages == null) return 1;
        final last = state.pages!.last;
        return last.length < 10 ? null : state.pages!.length + 1;
      },
      fetchPage: (pageKey) async {
        if (pageKey == 1) emit(const OwnerReportsState.salesLoading());
        final request = requestSalesModel.copyWith(page: pageKey);
        final response = await _getSalesListUseCase.execute(request);
        return response.fold(
          (failure) {
            emit(OwnerReportsState.salesError(failure));
            throw Exception(failure.message);
          },
          (data) {
            final items = data.data ?? [];
            final summary = data.summary != null
                ? SalesSummaryModel.fromJson(data.summary!)
                : null;
            if (items.isEmpty) {
              if (pageKey == 1) {
                emit(const OwnerReportsState.salesEmpty());
              }
              return items;
            }
            final displayItems =
                request.reversed ? items.reversed.toList() : items;
            emit(
              OwnerReportsState.salesLoaded(
                request.reversed
                    ? data.copyWith(data: data.data?.reversed.toList())
                    : data,
                summary,
              ),
            );
            return displayItems;
          },
        );
      },
    );

    documentPagingController = PagingController<int, DocumentModel>(
      getNextPageKey: (state) {
        if (state.pages == null) return 1;
        final last = state.pages!.last;
        return last.length < 10 ? null : state.pages!.length + 1;
      },
      fetchPage: (pageKey) async {
        final response = await _getDocumentUseCase.execute(
          OwnerPaginationRequest.createDefault(page: pageKey),
        );
        return response.fold<List<DocumentModel>>(
          (failure) => throw Exception(failure.message),
              (data) {
            // تأكد من عمل casting صريح هنا
          final List<DocumentModel> items = (data.data ?? []).cast<DocumentModel>();            return items;
          },
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // 🔹 UseCases
  // ---------------------------------------------------------------------------
  final GetAccountBalancesListUseCase _getAccountBalancesListUseCase;
  final GetAccountBalancesFilterUseCase _getAccountBalancesFilterUseCase;
  final GetAccountStatementListUseCase _getAccountStatementListUseCase;
  final GetAccountStatementFilterUseCase _getAccountStatementFilterUseCase;
  final GetSalesListUseCase _getSalesListUseCase;
  final GetSalesFilterUseCase _getSalesFilterUseCase;
  final GetCreditsStatitsticsUseCase _getCreditsStatitsticsUseCase;
  final GetDocumentUseCase _getDocumentUseCase;
  final LocalStorage _localStorage;

  RequestSalesModel requestSalesModel = RequestSalesModel.createDefault();
  RequestAccountBalanceModel requestAccountBalanceModel =
      RequestAccountBalanceModel.createDefault();
  RequestAccountStatementModel requestAccountStatementModel =
      RequestAccountStatementModel.createDefault();

  final SalesFilterSelection salesFilterSelection = SalesFilterSelection();
  final AccountBalanceFilterSelection accountBalanceFilterSelection =
      AccountBalanceFilterSelection();
  final AccountStatementFilterSelection accountStatementFilterSelection =
      AccountStatementFilterSelection();

  // ---------------------------------------------------------------------------
  // 🔹 Pagination Controllers
  // ---------------------------------------------------------------------------
  late final PagingController<int, AccountBalanceModel>
      accountBalancesPagingController;
  late final PagingController<int, AccountStatementModel>
      accountStatementPagingController;
  late final PagingController<int, SalesModel> salesPagingController;
  late final PagingController<int, DocumentModel> documentPagingController;

  // ---------------------------------------------------------------------------
  // 🔹 Other State
  // ---------------------------------------------------------------------------
  int selectedIndex = 0;
  CreditsRateModel? cachedCreditStatistic;

  // ---------------------------------------------------------------------------
  // 🔹 Change Tab
  // ---------------------------------------------------------------------------
  void changeTab(int index) {
    selectedIndex = index;
    emit(OwnerReportsState.tabChanged(index));
  }

  // ---------------------------------------------------------------------------
  // 📌 SAVED REPORT FILTERS (Create Report -> General Reports list)
  // ---------------------------------------------------------------------------
  List<SavedReportFilterModel> savedReportFilters = [];

  Future<void> loadSavedReportFilters() async {
    final raw = await _localStorage.get(StorageKeys.savedReportFilters);
    savedReportFilters = raw == null || raw.isEmpty
        ? []
        : (jsonDecode(raw) as List<dynamic>)
              .map(
                (e) =>
                    SavedReportFilterModel.fromJson(e as Map<String, dynamic>),
              )
              .toList();
    emit(OwnerReportsState.savedReportFiltersLoaded(savedReportFilters));
  }

  Future<void> saveReportFilters({
    required List<EnumReportsScreens> reportTypes,
    required DateTime fromDate,
    required DateTime toDate,
  }) async {
    final dateFormat = DateFormat('yyyy-MM-dd');
    final now = DateTime.now();
    final newEntries = reportTypes.map(
      (type) => SavedReportFilterModel(
        id: '${now.microsecondsSinceEpoch}-${type.index}',
        reportType: type,
        fromDate: dateFormat.format(fromDate),
        toDate: dateFormat.format(toDate),
      ),
    );

    savedReportFilters = [...newEntries, ...savedReportFilters];
    await _localStorage.save(
      StorageKeys.savedReportFilters,
      jsonEncode(savedReportFilters.map((e) => e.toJson()).toList()),
    );
    emit(OwnerReportsState.savedReportFiltersLoaded(savedReportFilters));
  }

  /// Clears the in-memory saved report filters (e.g. on logout), so the
  /// General Reports section reflects an empty list immediately without
  /// waiting for the app to restart and reload from storage.
  void clearSavedReportFilters() {
    savedReportFilters = [];
    emit(const OwnerReportsState.savedReportFiltersLoaded([]));
  }

  // ---------------------------------------------------------------------------
  // 📌 ACCOUNT BALANCES
  // ---------------------------------------------------------------------------
  Future<void> getAccountBalances(RequestAccountBalanceModel request) async {
    requestAccountBalanceModel = request;
    accountBalancesPagingController
      ..refresh()
      ..fetchNextPage();
  }

  Future<void> loadAccountBalancesFilter(String levelNo) async {
    emit(const OwnerReportsState.accountBalancesFilterLoading());
    try {
      final response = await _getAccountBalancesFilterUseCase.execute(
        levelNo: levelNo,
      );
      response.fold(
        (failure) =>
            emit(OwnerReportsState.accountBalancesFilterError(failure)),
        (filter) {
          final hasItems = filter.data != null;
          if (!hasItems) {
            emit(const OwnerReportsState.accountBalancesFilterEmpty());
          } else {
            emit(
              OwnerReportsState.accountBalancesFilterLoaded(
                filter.data ?? const FilterAccountBalanceModel(),
              ),
            );
          }
        },
      );
    } on Exception catch (e) {
      emit(
        OwnerReportsState.accountBalancesFilterError(
          AppExceptions(message: e.toString()),
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // 📌 ACCOUNT STATEMENT
  // ---------------------------------------------------------------------------
  Future<void> getAccountStatement(RequestAccountStatementModel request) async {
    requestAccountStatementModel = request;
    accountStatementPagingController
      ..refresh()
      ..fetchNextPage();
  }

  Future<void> loadAccountStatementFilter() async {
    emit(const OwnerReportsState.accountStatementFilterLoading());
    try {
      final response = await _getAccountStatementFilterUseCase.execute();
      response.fold(
        (failure) =>
            emit(OwnerReportsState.accountStatementFilterError(failure)),
        (filter) {
          final hasItems = (filter.data != null);
          if (!hasItems) {
            emit(const OwnerReportsState.accountStatementFilterEmpty());
          } else {
            emit(OwnerReportsState.accountStatementFilterLoaded(filter.data!));
          }
        },
      );
    } on Exception catch (e) {
      emit(
        OwnerReportsState.accountStatementFilterError(
          AppExceptions(message: e.toString()),
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // 📌 SALES
  // ---------------------------------------------------------------------------
  Future<void> getSales(RequestSalesModel request) async {
    requestSalesModel = request;
    salesPagingController
      ..refresh()
      ..fetchNextPage();
  }

  Future<void> loadSalesFilter() async {
    emit(const OwnerReportsState.salesFilterLoading());
    try {
      final response = await _getSalesFilterUseCase.execute();
      response.fold(
        (failure) => emit(OwnerReportsState.salesFilterError(failure)),
        (filter) {
          requestSalesModel = requestSalesModel.copyWith(
            branchNos:
                filter.data?.branches.map((e) => e.accountNo).toList() ?? [],
          );

          final hasItems = (filter.data?.branches ?? []).isNotEmpty;

          if (!hasItems) {
            emit(const OwnerReportsState.salesFilterEmpty());
          } else {
            emit(
              OwnerReportsState.salesFilterLoaded(
                filter.data ?? const FilterSalesModel(),
              ),
            );
          }
        },
      );
    } on Exception catch (e) {
      emit(
        OwnerReportsState.salesFilterError(
          AppExceptions(message: e.toString()),
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // 📌 CREDIT STATISTICS
  // ---------------------------------------------------------------------------
  Future<void> getCreditsRate() async {
    emit(const OwnerReportsState.creditStatisticLoading());
    final response = await _getCreditsStatitsticsUseCase.execute();
    response.fold(
      (failure) => emit(OwnerReportsState.creditStatisticError(failure)),
      (data) {
        cachedCreditStatistic = data;
        emit(OwnerReportsState.creditStatisticLoaded(data));
      },
    );
  }

  // ---------------------------------------------------------------------------
  // 🔹 Refresh helpers
  // ---------------------------------------------------------------------------
  void refreshAccountBalances() => accountBalancesPagingController
    ..refresh()
    ..fetchNextPage();

  void refreshAccountStatement() => accountStatementPagingController
    ..refresh()
    ..fetchNextPage();

  void refreshSales() => salesPagingController
    ..refresh()
    ..fetchNextPage();

  void refreshDocuments() => documentPagingController
    ..refresh()
    ..fetchNextPage();

  void refreshAll() {
    refreshAccountBalances();
    refreshAccountStatement();
    refreshSales();
    refreshDocuments();
  }

  // ---------------------------------------------------------------------------
  // 🔹 Lifecycle
  // ---------------------------------------------------------------------------
  @override
  Future<void> close() {
    accountBalancesPagingController.dispose();
    accountStatementPagingController.dispose();
    salesPagingController.dispose();
    documentPagingController.dispose();
    return super.close();
  }
}
