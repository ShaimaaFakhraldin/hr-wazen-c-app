import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';

part 'owner_credit_cubit.freezed.dart';
part 'owner_credit_state.dart';

@injectable
class OwnerCreditCubit extends Cubit<OwnerCreditState> {
  OwnerCreditCubit(this._getCreditsStatitsticsUseCase, this._getDocumentUseCase)
      : super(const OwnerCreditState());

  final GetCreditsStatitsticsUseCase _getCreditsStatitsticsUseCase;
  final GetDocumentUseCase _getDocumentUseCase;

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

  /// Fetch document list (pagination)
  Future<void> getDocumentList({bool isRefresh = false, int perPage = 15}) async {
    if (state.isLoadingDocument) return; // Prevent duplicate calls

    final pageToRequest = isRefresh ? 1 : state.page;

    emit(state.copyWith(
      isLoadingDocument: true,
      isRefreshing: isRefresh,
      error: null,
    ));

    final request = OwnerPaginationRequest(
      page: pageToRequest,
      perPage: perPage,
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
        // Merge old and new data
        final newList = isRefresh
            ? response.data.whereType<DocumentModelData>().toList()
            : [
          ...?state.documentModel?.data.whereType<DocumentModelData>(),
          ...response.data.whereType<DocumentModelData>(),
        ];

        final updatedDocumentModel = response.copyWith(data: newList);

        emit(state.copyWith(
          documentModel: updatedDocumentModel,
          isLoadingDocument: false,
          hasMoreDocuments: response.pagination?.hasMorePages ?? false,
          page: pageToRequest + 1,
        ));
      },
    );
  }

  /// Reset the document list (for pull-to-refresh)
  void resetDocuments() {
    emit(state.copyWith(
      documentModel: null,
      hasMoreDocuments: true,
      isLoadingDocument: false,
      page: 1,
    ));
  }
}
