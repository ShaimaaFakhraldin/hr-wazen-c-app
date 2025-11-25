import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/repository/owner_timeline_repository.dart';
import 'package:hr_wazen/features/owner/owner_timeline/domain/use_cases/get_financial_summary_use_case.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:injectable/injectable.dart';
@injectable
class OwnerTimelineCubit extends Cubit<OwnerTimelineState> {
  OwnerTimelineCubit(this._ownerTimelineRepository) : super(const OwnerTimelineState());
  final GetFinancialSummaryUseCase _ownerTimelineRepository;
  void changeTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  void setLoading(bool value) {
    emit(state.copyWith(isLoading: value));
  }

  Future<void> getOwnerFinancialSummary({bool showLoader = true}) async {
    if (showLoader) emit(state.copyWith(isLoading: true, error: null));
    try {
      final response = await _ownerTimelineRepository.execute();
      response.fold(
            (failure) => emit(state.copyWith(isLoading: false, error: failure.message)),
            (success) => emit(state.copyWith(isLoading: false, summaryData: success.data ?? null)),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
