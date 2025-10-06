import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/over_time_report_details_state.dart';


class OverTimeReportDetailsCubit extends Cubit<OverTimeReportDetailsState> {
  OverTimeReportDetailsCubit() : super(const OverTimeReportDetailsState.initial());
}
