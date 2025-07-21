import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/di/dependencies.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendence_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendence_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/dummy/details_data.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/report_details_card.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/report_details_list.dart';
import 'package:hr_wazen/features/tasks/data/dummy/sample_data.dart';
import 'package:hr_wazen/shared/report_details/report_details_model.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
import 'package:hr_wazen/shared/widgets/loading_list_view.dart';

part 'attendance_report_details_screen_content.dart';

@RoutePage()
class AttendanceReportDetailsScreen extends StatelessWidget {
  const AttendanceReportDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AttendenceReportDetailsCubit>(
      create: (context) =>
          getIt<AttendenceReportDetailsCubit>()
            ..onDateSelected(DateTime.now(), withLoading: true),
      child: const Scaffold(body: _ReportDetailsView()),
    );
  }
}

class _ReportDetailsView extends StatelessWidget {
  const _ReportDetailsView();

  @override
  Widget build(BuildContext context) {
    final tasksCubit = context.read<AttendenceReportDetailsCubit>();

    return BlocConsumer<
      AttendenceReportDetailsCubit,
      AttendenceReportDetailsState
    >(
      listener: (previous, current) {
        current.whenOrNull(onDateSelectedChange: (date) {});
      },
      builder: (context, state) {
        return state.maybeWhen(
          initial: () => const SizedBox(),
          // loading: () => LoadingListView(
          //   child: ReportDetailsCard(
          //     loading: true,
          //     detailsModel: DetailsData.getReportDetailsForDate(
          //       DateTime.now(),
          //     )[0],
          //   ),
          // ),
          emptyList: () {
            return const _AttendanceReportDetailsScreenContent(details: []);
          },
          loadReportDetailsList: (list) =>
              _AttendanceReportDetailsScreenContent(details: list),

          orElse: () {
            return Container();
          },
        );
      },
    );
  }
}
