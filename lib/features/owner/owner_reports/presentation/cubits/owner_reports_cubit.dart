import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:injectable/injectable.dart';

part 'owner_reports_state.dart';
part 'owner_reports_cubit.freezed.dart';

@injectable
class OwnerReportsCubit extends Cubit<OwnerReportsState> {
  OwnerReportsCubit(this._getAccountBalancesListUseCase,
      this._getAccountBalancesFilterUseCase,
      this._getAccountStatementListUseCase,
      this._getAccountStatementFilterUseCase,
      this._getSalesListUseCase,
      this._getSalesFilterUseCase,
      this._getCreditsStatitsticsUseCase,
      this._getDocumentUseCase,) : super(const OwnerReportsState.initial()) {
    _initAccountBalancesPagination();
    _initAccountStatementPagination();
    _initSalesPagination();
    _initDocumentPagination();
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

  RequestSalesModel requestSalesModel = RequestSalesModel.createDefault();
  RequestAccountBalanceModel requestAccountBalanceModel =
      RequestAccountBalanceModel.createDefault();
  RequestAccountStatementModel requestAccountStatementModel =
      RequestAccountStatementModel.createDefault();

  // ---------------------------------------------------------------------------
  // 🔹 Pagination Controllers
  // ---------------------------------------------------------------------------
  final PagingController<int, AccountBalanceModel>
  accountBalancesPagingController = PagingController(firstPageKey: 1);

  final PagingController<int, AccountStatementModel>
  accountStatementPagingController = PagingController(firstPageKey: 1);

  final PagingController<int, SalesModel> salesPagingController =
      PagingController(firstPageKey: 1);

  final PagingController<int, DocumentModel> documentPagingController =
      PagingController(firstPageKey: 1);

  // ---------------------------------------------------------------------------
  // 🔹 Other State
  // ---------------------------------------------------------------------------
  int selectedIndex = 0;
  CreditsRateModel? cachedCreditStatistic;

  // ---------------------------------------------------------------------------
  // 🔹 Init Pagination for each Controller
  // ---------------------------------------------------------------------------
  void _initAccountBalancesPagination() {
    accountBalancesPagingController.addPageRequestListener(
      (pageKey) => getAccountBalances(
        RequestAccountBalanceModel.createDefault(page: pageKey),
      ),
    );
  }

  void _initAccountStatementPagination() {
    accountStatementPagingController.addPageRequestListener(
      (pageKey) => getAccountStatement(
        RequestAccountStatementModel.createDefault(page: pageKey),
      ),
    );
  }

  void _initSalesPagination() {
    salesPagingController.addPageRequestListener(
      (pageKey) => getSales(
        RequestSalesModel.createDefault(page: pageKey),
      ),
    );
  }

  void _initDocumentPagination() {
    documentPagingController.addPageRequestListener(
      (pageKey) => getDocuments(
        OwnerPaginationRequest.createDefault(page: pageKey),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 🔹 Change Tab
  // ---------------------------------------------------------------------------
  void changeTab(int index) {
    selectedIndex = index;
    emit(OwnerReportsState.tabChanged(index));
  }

  // ---------------------------------------------------------------------------
  // 📌 ACCOUNT BALANCES
  // ---------------------------------------------------------------------------
  Future<void> getAccountBalances(RequestAccountBalanceModel request) async {
    emit(const OwnerReportsState.accountBalancesLoading());
    requestAccountBalanceModel = request;
    try {
      final response = await _getAccountBalancesListUseCase.execute(request);
      response.fold(
        (failure) {
          accountBalancesPagingController.error = Exception(failure.message);
          emit(OwnerReportsState.accountBalancesError(failure));
        },
        (data) {
          final items = data.data ?? [];
          if (items.isEmpty) {
            emit(const OwnerReportsState.accountBalancesEmpty());
          } else {
            emit(
              OwnerReportsState.accountBalancesLoaded(data),
            );
          }
          _appendPage(
            controller: accountBalancesPagingController,
            items: items,
            page: requestAccountBalanceModel.page,
          );
        },
      );
    } on Exception catch (e) {
      emit(
        OwnerReportsState.accountBalancesError(
          AppExceptions(message: e.toString()),
        ),
      );
    }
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
    emit(const OwnerReportsState.accountStatementLoading());
    requestAccountStatementModel = request;
    try {
      final response = await _getAccountStatementListUseCase.execute(request);
      response.fold(
        (failure) {
          accountStatementPagingController.error = Exception(failure.message);
          emit(OwnerReportsState.accountStatementError(failure));
        },
        (data) {
          final items = data.data ?? [];
          if (items.isEmpty) {
            emit(const OwnerReportsState.accountStatementEmpty());
          } else {
            emit(
              OwnerReportsState.accountStatementLoaded(data),
            );
          }

          _appendPage(
            controller: accountStatementPagingController,
            items: items,
            page: requestAccountStatementModel.page,
          );
        },
      );
    } on Exception catch (e) {
      emit(
        OwnerReportsState.accountStatementError(
          AppExceptions(message: e.toString()),
        ),
      );
    }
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
    emit(const OwnerReportsState.salesLoading());
    try {
      final response = await _getSalesListUseCase.execute(requestSalesModel);
      response.fold(
        (failure) {
          salesPagingController.error = Exception(failure.message);
          emit(OwnerReportsState.salesError(failure));
        },
        (data) {
          final items = data.data ?? [];
          if (items.isEmpty) {
            emit(const OwnerReportsState.salesEmpty());
          } else {
            emit(
              OwnerReportsState.salesLoaded(
                request.reversed
                    ? data.copyWith(data: data.data?.reversed.toList())
                    : data,
              ),
            );
          }

          _appendPage(
            controller: salesPagingController,
            items: request.reversed
                ? data.data?.reversed.toList() ?? []
                : data.data ?? [],
            page: requestSalesModel.page,
          );
        },
      );
    } on Exception catch (e) {
      emit(
        OwnerReportsState.salesError(
          AppExceptions(message: e.toString()),
        ),
      );
    }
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
  // 📌 DOCUMENTS
  // ---------------------------------------------------------------------------
  Future<void> getDocuments(OwnerPaginationRequest request) async {
    final response = await _getDocumentUseCase.execute(request);
    response.fold(
      (failure) => documentPagingController.error = Exception(failure.message),
      (data) => _appendPage(
        controller: documentPagingController,
        items: data.data ?? [],
        page: request.page,
      ),
    );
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
  // 🔹 Helpers
  // ---------------------------------------------------------------------------
  void _appendPage<T>({
    required PagingController<int, T> controller,
    required List<T> items,
    required int page,
    int pageSize = 10,
  }) {
    final isLastPage = items.length < pageSize;
    if (isLastPage) {
      controller.appendLastPage(items);
    } else {
      controller.appendPage(items, page + 1);
    }
  }

  void refreshAccountBalances() => accountBalancesPagingController.refresh();

  void refreshAccountStatement() => accountStatementPagingController.refresh();

  void refreshSales() => salesPagingController.refresh();

  void refreshDocuments() => documentPagingController.refresh();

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
