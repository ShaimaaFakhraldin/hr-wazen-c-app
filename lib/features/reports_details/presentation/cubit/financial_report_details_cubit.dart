import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:hr_wazen/core/eventbus/event_bus_manager.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/domain/usecase/get_financial_report_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/financial_report_details_state.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';


@injectable
class FinancialReportDetailsCubit extends Cubit<FinancialReportDetailsState> {
  FinancialReportDetailsCubit(this.getFinancialReportDetailsUseCase)
      : super(const FinancialReportDetailsState.initial()) {
    _subscription = eventBus.on<RefreshDetailsReportEvent>().listen((event) {
      onDateSelected(event.date, withLoading: true);
    });

}

  late final StreamSubscription _subscription;
 //late final FinancialDetailsData allReports ;
  FinancialDetailsData? allReports;


  DateTime selectedDate = DateTime.now();
  final GetFinancialReportDetailsUseCase getFinancialReportDetailsUseCase;

  Future<void> fetchReportDetails(
      int reportId,
      String date, {
        bool withLoading = false,
      }) async {
    if (withLoading) {
      emit(const FinancialReportDetailsState.loading());
    }
    try {
      DateTime newDate = DateFormat('yyyy-MM').parse(date);

      selectedDate=newDate;
      final result = await getFinancialReportDetailsUseCase.execute(
        reportId,
        date,
      );
      result.fold(
            (failure) => emit(
              FinancialReportDetailsState.error(failure.message),
        ),
            (response) {
          allReports = response.data!;
          _emitFilteredData(selectedDate);
        },
      );
    } catch (e) {
      emit(FinancialReportDetailsState.error(e.toString()));
    }
  }

  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;
    final formattedDate = DateFormat('yyyy-MM').format(selectedDate);
    // If loading is requested, fetch from API
    if (withLoading) {
      await fetchReportDetails(
        4, // replace with your actual reportId
        formattedDate,
        withLoading: true,
      );
      return;
    }
    _emitFilteredData(date);
  }

  void _emitFilteredData(DateTime date) {
    final formattedMonth = DateFormat('yyyy-MM').format(date);

    // Check if this report’s month matches the selected month
    if (allReports?.yearMonth == formattedMonth) {
      emit(FinancialReportDetailsState.loadReportDetailsList(
        allReports!,
        date,
      ));
    } else {
      emit(const FinancialReportDetailsState.emptyList());
    }
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
