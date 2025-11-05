import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hr_wazen/config/constants/app_dimens.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/dashboard/presentation/widgets/start_work_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/owner_reports.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/screens/reports_content_screen.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/credits_widget.dart';
import 'package:hr_wazen/features/owner/owner_reports/presentation/widgets/filter/report_filter_widget.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/cubits/owner_timeline_cubit.dart';
import 'package:hr_wazen/features/owner/owner_timeline/presentation/widgets/owner_timeline_main_view.dart';
import 'package:hr_wazen/shared/owner_chart/switch_button_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/sheets/modal_sheet_wrapper.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

part 'owner_reports_screen_content.dart';

@RoutePage()
class OwnerReportScreen extends StatelessWidget {
  const OwnerReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OwnerReportsCubit>(
      create: (context) => OwnerReportsCubit(),
      child: const _OwnreReportScreenContent(),
    );
  }
}
