import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/owner_pagination_request.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/use_cases/get_credits_statitstics_use_case.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/use_cases/get_document_use_case.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

part 'owner_reports_state.dart';

part 'owner_reports_cubit.freezed.dart';

@injectable
class OwnerReportsCubit extends Cubit<OwnerReportsState> {
  OwnerReportsCubit(
    this._getAccountBalancesListUseCase,
    this._getAccountBalancesFilterUseCase,
    this._getAccountStatementListUseCase,
    this._getAccountStatementFilterUseCase,
    this._getSalesListUseCase,
    this._getSalesFilterUseCase,
    this._getCreditsStatitsticsUseCase, this._getDocumentUseCase,
      this._firstRecordUseCase,

      ) : super(const OwnerReportsState.initial());

  final GetAccountBalancesListUseCase _getAccountBalancesListUseCase;
  final GetAccountBalancesFilterUseCase _getAccountBalancesFilterUseCase;
  final GetAccountStatementListUseCase _getAccountStatementListUseCase;
  final GetAccountStatementFilterUseCase _getAccountStatementFilterUseCase;
  final GetSalesListUseCase _getSalesListUseCase;
  final GetSalesFilterUseCase _getSalesFilterUseCase;
  final GetCreditsStatitsticsUseCase _getCreditsStatitsticsUseCase;
  final GetDocumentUseCase _getDocumentUseCase;
  final GetFirstRecordUseCase _firstRecordUseCase;



  int selectedIndex = 0;
  CreditsRateModel? cachedCreditStatistic;

  // ---------------------------------------------------------------------------
  // 🔹 Change tab
  // ---------------------------------------------------------------------------
  void changeTab(int index) {
    selectedIndex = index;
    emit(OwnerReportsState.tabChanged(index));
  }

  // ---------------------------------------------------------------------------
  // 📌 ACCOUNT BALANCES
  // ---------------------------------------------------------------------------
  Future<void> loadAccountBalances(RequestAccountBalanceModel request) async {
    emit(const OwnerReportsState.accountBalancesLoading());
    final response = await _getAccountBalancesListUseCase.execute(request);

    await response.fold(
      (failure) {
        emit(OwnerReportsState.accountBalancesError(failure));
      },
      (data) {
        final items = data.data ?? [];
        if (items.isEmpty) {
          emit(const OwnerReportsState.accountBalancesEmpty());
        } else {
          emit(OwnerReportsState.accountBalancesLoaded(data));
        }
      },
    );
  }

  Future<void> loadAccountBalancesFilter(String levelNo) async {
    emit(const OwnerReportsState.accountBalancesFilterLoading());
    final response = await _getAccountBalancesFilterUseCase.execute(
      levelNo: levelNo,
    );
    await response.fold(
      (failure) {
        emit(OwnerReportsState.accountBalancesFilterError(failure));
      },
      (filter) {
        emit(OwnerReportsState.accountBalancesFilterLoaded(filter));
      },
    );
  }

  // ---------------------------------------------------------------------------
  // 📌 ACCOUNT STATEMENT
  // ---------------------------------------------------------------------------
  Future<void> loadAccountStatement(
    RequestAccountStatementModel request,
  ) async {
    emit(const OwnerReportsState.accountStatementLoading());
    final response = await _getAccountStatementListUseCase.execute(request);

    await response.fold(
      (failure) {
        emit(OwnerReportsState.accountStatementError(failure));
      },
      (data) {
        final items = data.data ?? [];
        if (items.isEmpty) {
          emit(const OwnerReportsState.accountStatementEmpty());
        } else {
          emit(OwnerReportsState.accountStatementLoaded(data));
        }
      },
    );
  }

  Future<void> loadAccountStatementFilter() async {
    emit(const OwnerReportsState.accountStatementFilterLoading());
    final response = await _getAccountStatementFilterUseCase.execute();

    await response.fold(
      (failure) {
        emit(OwnerReportsState.accountStatementFilterError(failure));
      },
      (filter) {
        emit(OwnerReportsState.accountStatementFilterLoaded(filter));
      },
    );
  }

  // ---------------------------------------------------------------------------
  // 📌 SALES
  // ---------------------------------------------------------------------------
  Future<void> loadSales(RequestSalesModel request) async {
    emit(const OwnerReportsState.salesLoading());
    final response = await _getSalesListUseCase.execute(request);

    await response.fold(
      (failure) {
        emit(OwnerReportsState.salesError(failure));
      },
      (data) {
        final items = data.data ?? [];
        if (items.isEmpty) {
          emit(const OwnerReportsState.salesEmpty());
        } else {
          emit(OwnerReportsState.salesLoaded(data));
        }
      },
    );
  }

  Future<void> loadSalesFilter() async {
    emit(const OwnerReportsState.salesFilterLoading());
    final response = await _getSalesFilterUseCase.execute();

    await response.fold(
      (failure) {
        emit(OwnerReportsState.salesFilterError(failure));
      },
      (filter) {
        emit(OwnerReportsState.salesFilterLoaded(filter));
      },
    );
  }

  // credis
  Future<void> getCreditsRate({bool showLoader = true}) async {
    emit(const OwnerReportsState.creditStatisticLoading());
    try {
      final response = await _getCreditsStatitsticsUseCase.execute();
      response.fold(
        (failure) => emit(OwnerReportsState.creditStatisticError(failure)),
        (data) {
          cachedCreditStatistic=data;
          emit(OwnerReportsState.creditStatisticLoaded(data));
        },
      );
    } catch (e) {
      emit(
        OwnerReportsState.creditStatisticError(
          AppExceptions.getDioException(e),
        ),
      );
    }
  }



  /// get document
  Future<void> getDocumentList (OwnerPaginationRequest request) async {
    emit(const OwnerReportsState.getDocumentLoading());
    final response = await _getDocumentUseCase.execute(request);

    await response.fold(
          (failure) {
        emit(OwnerReportsState.accountBalancesError(failure));
      },
          (data) {
        final items = data.data ?? [];
        if (items.isEmpty) {
          emit(const OwnerReportsState.accountBalancesEmpty());
        } else {
          print('Document::${data.data.toString()}');
          emit(OwnerReportsState.getDocumentLoaded(data));
        }
      },
    );
  }

//first record

// Future<void> loadFirstRecord() async {
//   emit(const OwnerReportsState.salesLoading());
//   final response = await _firstRecordUseCase.execute();
//
//   await response.fold(
//         (failure) {
//       emit(OwnerReportsState.salesError(failure));
//     },
//         (data) {
//       final items = data;
//       emit(OwnerReportsState.salesLoaded(data));
//           },
//   );
// }
}
