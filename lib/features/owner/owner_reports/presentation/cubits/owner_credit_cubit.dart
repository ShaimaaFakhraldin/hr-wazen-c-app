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
    if (showLoader) {
      emit(state.copyWith(creditStatisticLoading: true, error: null));
    }
    try {
      final response = await _getCreditsStatitsticsUseCase.execute();
      response.fold(
        (failure) => emit(
          state.copyWith(creditStatisticLoading: false, error: failure.message),
        ),
        (success) => emit(
          state.copyWith(creditStatisticLoading: false, creditModel: success),
        ),
      );
    } catch (e) {
      emit(state.copyWith(creditStatisticLoading: false, error: e.toString()));
    }
  }


  Future<void> getDocumentList(OwnerPaginationRequest request) async {
    emit(state.copyWith(isLoadingDocument: true, error: null));

   try{
     final response = await _getDocumentUseCase.execute(request);

     response.fold(
           (failure) => emit(
         state.copyWith(isLoadingDocument: false, error: failure.message),
       ),
           (success) => emit(
         state.copyWith(isLoadingDocument: false, documentModel: success),
       ),
     );
    }
   catch (e) {
     emit(state.copyWith(isLoadingDocument: false, error: e.toString()));
   }
  }
}
