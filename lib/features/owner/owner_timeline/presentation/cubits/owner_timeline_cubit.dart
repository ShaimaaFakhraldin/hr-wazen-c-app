import 'package:bloc/bloc.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
@injectable
class OwnerTimelineCubit extends Cubit<OwnerTimelineState> {
  OwnerTimelineCubit(this._ownerTimelineRepository,
      this._dashboardSummaryUseCase) : super(const OwnerTimelineState());
  final GetFinancialSummaryUseCase _ownerTimelineRepository;
  final GetDashboardSummaryUseCase _dashboardSummaryUseCase;
  DashboardSummary dashboardSummary = const DashboardSummary(
    status: 'Not loaded',
  );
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

  Future<void> getOwnerDashboardSummary(bool showLoader,{DateTime? datetime}) async {
    if (showLoader) {
      emit(state.copyWith(
        isDashboardSummaryLoading: true,
        error: null));
    }
    try {
      final now = DateTime.now();
      final formattedDate = DateFormat('yyyy-MM').format(datetime ?? now);
      final response = await _dashboardSummaryUseCase.execute(formattedDate);
      response.fold(
            (failure) {
              dashboardSummary=const DashboardSummary(status: 'error');
              emit(state.copyWith(
                error: failure.message));},
            (success) {
              if (success.data != null) {
                dashboardSummary = success.copyWith(status: 'Loaded');
                emit(state.copyWith(
                  dashboardSummaryData: dashboardSummary,
                ));
              } else {
                emit(state.copyWith(error: ''));
              }
            } );
    } catch (e) {
      emit(state.copyWith( error: e.toString()));
    }
  }

}
