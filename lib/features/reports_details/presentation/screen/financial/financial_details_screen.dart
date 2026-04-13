import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/eventbus/report_details_event.dart';
import 'package:hr_wazen/features/reports/data/enums/reports_type.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/financial_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/financial_report_details_state.dart';
import 'package:hr_wazen/features/reports_details/presentation/widget/finance/financial_details_card.dart';
import 'package:hr_wazen/features/tasks/domain/enums/task_status_enum.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/date_selector_widget.dart';
part 'financial_details_screen_content.dart';


@RoutePage()
class FinancialDetailsScreen extends StatelessWidget {
  const FinancialDetailsScreen({super.key, this.month});
  final String?  month;

  @override
  Widget build(BuildContext context) {
    final queryParams = context.routeData.queryParams;
    final newMonth = queryParams.get('month');
    print('MONTHHHH:$newMonth');
    return BlocProvider<FinancialReportDetailsCubit>(
      create: (context) =>
      getIt<FinancialReportDetailsCubit>()..fetchReportDetails(ReportType.finance.value,newMonth.toString(),withLoading: true),
      child: const Scaffold(body: _FinancialDetailsScreenContent()),
    );
  }
}