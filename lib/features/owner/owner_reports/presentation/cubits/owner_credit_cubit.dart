import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_form.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/use_cases/change_document_status_use_case.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/cubits/owner_credit_state.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';


@injectable
class OwnerCreditCubit extends Cubit<OwnerCreditState> {
  OwnerCreditCubit(
      this._getCreditsStatitsticsUseCase,
      this._getDocumentUseCase,
      this._firstRecordUseCase,
      this._financialTableUseCase, this._changeDocumentStatusUseCase)
    : super(const OwnerCreditState());

  final GetCreditsStatitsticsUseCase _getCreditsStatitsticsUseCase;
  final GetDocumentUseCase _getDocumentUseCase;
  final GetFirstRecordUseCase _firstRecordUseCase;
  final GetFinancialTableUseCase _financialTableUseCase;
  final ChangeDocumentStatusUseCase _changeDocumentStatusUseCase;


  /// Fetch credit statistics
  Future<void> getCreditsRate({bool showLoader = true}) async {
    if (showLoader) emit(state.copyWith(creditStatisticLoading: true, error: null));

    final response = await _getCreditsStatitsticsUseCase.execute();

    response.fold(
          (failure) => emit(state.copyWith(
        creditStatisticLoading: false,
        error: failure.message,
      )),
          (success) => emit(state.copyWith(
        creditStatisticLoading: false,
        creditModel: success,
      )),
    );
  }

  /// Reset the document list (for pull-to-refresh)
  void resetDocuments() {
    emit(state.copyWith(
      documentModel: null,
      allDocuments: [],      // Important: Clear the list
      searchDocuments: [],   // Important: Clear search
      hasMoreDocuments: true,
      isLoadingDocument: false,
      page: 1,
    ));
  }
  Future<void> getFirstRecord({bool showLoader = true}) async {
    if (showLoader) {
      emit(state.copyWith(isFirstRecordLoading: true, reportsError: null));
    }
    try {
      final response = await _firstRecordUseCase.execute();
      response.fold(
            (failure) => emit(
          state.copyWith(isFirstRecordLoading: false,
              reportsError: failure.message),
        ),
            (success) => emit(
          state.copyWith(isFirstRecordLoading: false,
              firstRecordData: success),
        ),
      );
    } catch (e) {
      emit(state.copyWith(isFirstRecordLoading: false,
          reportsError: e.toString()));
    }
  }

  //FinancialTable reports
  Future<void> getFinancialTable(bool showLoader,{DateTime? datetime}) async {
    try {
      final now = DateTime.now();
      final formattedDate = DateFormat('yyyy-MM').format(datetime ?? now);
      if (showLoader) {
        emit(state.copyWith(isFinancialLoading: true, financialError: null));
      }
      final response = await _financialTableUseCase.execute(formattedDate);
      response.fold(
            (failure) => emit(
          state.copyWith(isFinancialLoading: false,
              financialError: failure.message),
        ),
            (success) => emit(
          state.copyWith(isFinancialLoading: false,
              financialData: success),
        ),
      );
    } catch (e) {
      emit(state.copyWith(isFinancialLoading: false,
          financialError: e.toString()));
    }
  }

  //FinancialTable chart reports
  Future<void> getFinancialChart(bool showLoader,{DateTime? datetime}) async {
    try {
      final now = DateTime.now();
      final formattedDate = DateFormat('yyyy-MM').format(datetime ?? now);
      if (showLoader) {
        emit(state.copyWith(isFinancialChartLoading: true, financialError: null));
      }
      final response = await _financialTableUseCase.execute(formattedDate);
      response.fold(
            (failure) => emit(
          state.copyWith(isFinancialChartLoading: false,
              financialError: failure.message),
        ),
            (success) => emit(
          state.copyWith(isFinancialChartLoading: false,
              financialChartData: success),
        ),
      );
    } catch (e) {
      emit(state.copyWith(isFinancialChartLoading: false,
          financialError: e.toString()));
    }
  }


  //search document
  void searchDocuments(String query) {
    if (query.trim().isEmpty) {
      emit(state.copyWith(searchDocuments: state.allDocuments));
      return;
    }

    final q = query.toLowerCase();
      print('queryWordddd:$q');
      print(state.allDocuments);
    final filtered = state.allDocuments.where((doc) {
      final type = doc.documentType?.toLowerCase() ?? '';
      final number = doc.documentNo?.toString() ?? '';
      final createdBy = doc.createdBy?.toLowerCase() ?? '';

      return type.contains(q) ||
          number.contains(q) ||
          createdBy.contains(q);
    }).toList();
 print('filterd:::$filtered');
    emit(state.copyWith(searchDocuments: filtered));
  }

  // sort
  Future<void> getDocumentList({
    bool isRefresh = false,
    int perPage = 15,
    int? isApproved, // optional
  }) async {
    if (state.isLoadingDocument) return;

    final pageToRequest = isRefresh ? 1 : state.page;

    final filter = isApproved ?? state.currentFilter;

    emit(state.copyWith(
      isLoadingDocument: true,
      isRefreshing: isRefresh,
      error: null,
      currentFilter: filter, // save the current filter
    ));

    final request = OwnerPaginationRequest(
      page: pageToRequest,
      perPage: perPage,
      isApproved: filter,
    );

    final result = await _getDocumentUseCase.execute(request);

    result.fold(
          (failure) {
        emit(state.copyWith(
          isLoadingDocument: false,
          error: failure.message,
        ));
      },
          (response) {
        final newDocs = response.data.whereType<DocumentModelData>().toList();

        final updatedAllDocs = isRefresh
            ? newDocs
            : [...state.allDocuments, ...newDocs];

        emit(state.copyWith(
          documentModel: response.copyWith(data: updatedAllDocs),
          allDocuments: updatedAllDocs,
          searchDocuments: updatedAllDocs,
          isLoadingDocument: false,
          hasMoreDocuments: response.pagination?.hasMorePages ?? false,
          page: pageToRequest + 1,
        ));
      },
    );
  }


  void applyFilter(int? filterValue, int perPage) {

    emit(state.copyWith(
      documentModel: null,
      allDocuments: [],
      searchDocuments: [],
      page: 1,
      currentFilter: filterValue,
      hasMoreDocuments: true,
    ));

    getDocumentList(perPage: perPage, isApproved: filterValue, isRefresh: true);
  }



  Future<void> updateDocumentStatus(DocumentForm documentModelForm) async {

    emit(state.copyWith(isLoadingDocumentStatus: true, error: null));
    print('Enter UPDATEDOCUMENT:$documentModelForm');
    final result = await _changeDocumentStatusUseCase.execute(
      documentFormModel: documentModelForm,
    );

    result.fold(
          (failure) => emit(state.copyWith(
            isLoadingDocumentStatus: false,
        error: failure.message,
      )),
          (success) {
            emit(state.copyWith(
              isLoadingDocumentStatus: false,
              success: success.message,
            ));
        resetDocuments();
        Future.wait([
          getCreditsRate(showLoader: false),
          getDocumentList(isRefresh: true),
        ]);
      },
    );
  }
  void clearMessages() {
    emit(state.copyWith(success: null, error: null));
  }
}
