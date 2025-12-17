import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/credits_rate_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/document_model.dart';
import 'package:hr_wazen/features/owner/owner_reports/data/models/owner_pagination_request.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/use_cases/get_credits_statitstics_use_case.dart';
import 'package:hr_wazen/features/owner/owner_reports/domain/use_cases/get_document_use_case.dart';
import 'package:injectable/injectable.dart';

part 'owner_credit_state.dart';
part 'owner_credit_cubit.freezed.dart';

@injectable
class OwnerCreditCubit extends Cubit<OwnerCreditState> {
  OwnerCreditCubit(this._getCreditsStatitsticsUseCase, this._getDocumentUseCase)
      : super(const OwnerCreditState());

  final GetCreditsStatitsticsUseCase _getCreditsStatitsticsUseCase;
  final GetDocumentUseCase _getDocumentUseCase;

  Future<void> getCreditsRate({bool showLoader = true}) async {
    if (showLoader) emit(state.copyWith(creditStatisticLoading: true, error: null));

    final response = await _getCreditsStatitsticsUseCase.execute();

    response.fold(
          (failure) => emit(state.copyWith(creditStatisticLoading: false, error: failure.message)),
          (success) => emit(state.copyWith(creditStatisticLoading: false, creditModel: success)),
    );
  }

  Future<void> getDocumentList({bool isRefresh = false, int perPage = 2}) async {
    if (state.isLoadingDocument) return;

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
        // Filter out null items to prevent UI crash
        final newList = isRefresh
            ? response.data.whereType<DocumentModelData>().toList()
            : [
          ...?state.documentModel?.data.whereType<DocumentModelData>(),
          ...response.data.whereType<DocumentModelData>(),
        ];

        // Ensure pagination object is preserved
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




  /// Resets the document list completely (used on pull-to-refresh)
  void resetDocuments() {
    emit(state.copyWith(
      documentModel: null,
      hasMoreDocuments: true,
      isLoadingDocument: false,
      page: 1, // reset page to 1
    ));
  }
}


