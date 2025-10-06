import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:hr_wazen/core/eventbus/event_bus_manager.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports_details/data/model/holiday_details.dart';
import 'package:hr_wazen/features/reports_details/domain/usecase/get_holiday_report_details_use_case.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/holiday_report_details_state.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

@injectable
class HolidayReportDetailsCubit extends Cubit<HolidayReportDetailsState> {
  HolidayReportDetailsCubit(this.getHolidayReportDetailsUseCase)
    : super(const HolidayReportDetailsState.initial()) {
    _subscription = eventBus.on<RefreshDetailsReportEvent>().listen((event) {
      onDateSelected(event.date, withLoading: true);
    });
  }
  late final StreamSubscription _subscription;
  List<HolidayDetailsData> allReports = [];
  DateTime selectedDate = DateTime.now();
  final GetHolidayReportDetailsUseCase getHolidayReportDetailsUseCase;

  Future<void> fetchReportDetails(
    int reportId,
    String date, {
    bool withLoading = false,
  }) async {
    if (withLoading) {
      emit(const HolidayReportDetailsState.loading());
    }
    try {
      DateTime newDate = DateFormat('yyyy-MM').parse(date);

      selectedDate=newDate;
      final result = await getHolidayReportDetailsUseCase.execute(
        reportId,
        date,
      );
      result.fold(
        (failure) => emit(
          HolidayReportDetailsState.error(failure.message),
        ),
        (response) {
          allReports = response.data;
          _emitFilteredData(selectedDate);
        },
      );
    } catch (e) {
      emit(HolidayReportDetailsState.error(e.toString()));
    }
  }

  Future<void> onDateSelected(DateTime date, {bool withLoading = false}) async {
    selectedDate = date;
    _emitFilteredData(date);
  }

  void _emitFilteredData(DateTime date) {
    final filtered = allReports.where((r) {
      try {
        final reportDate = DateTime.parse(r.vacationStartDate.toString());
        return reportDate.year == date.year &&
            reportDate.month == date.month &&
            reportDate.day == date.day;
      } catch (_) {
        return false;
      }
    }).toList();

    emit(HolidayReportDetailsState.loadReportDetailsList(filtered, date));
  }



  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
