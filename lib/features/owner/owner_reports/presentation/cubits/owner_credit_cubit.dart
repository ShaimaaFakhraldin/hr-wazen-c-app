import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

part 'owner_credit_cubit.freezed.dart';
part 'owner_credit_state.dart';

@injectable
class OwnerCreditCubit extends Cubit<OwnerCreditState> {
  OwnerCreditCubit(
      this._getCreditsStatitsticsUseCase,
      this._getDocumentUseCase,
      this._firstRecordUseCase,
      this._financialTableUseCase)
    : super(const OwnerCreditState());
  final GetCreditsStatitsticsUseCase _getCreditsStatitsticsUseCase;
  final GetDocumentUseCase _getDocumentUseCase;
  final GetFirstRecordUseCase _firstRecordUseCase;
  final GetFinancialTableUseCase _financialTableUseCase;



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

  //first record reports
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
}
