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
