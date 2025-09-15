import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/config/constants/app_colors.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/data/dummy/reports_sample_data.dart';
import 'package:hr_wazen/features/reports/data/models/reports_model.dart';
import 'package:hr_wazen/features/reports/presentation/cubits/reports_cubit.dart';
import 'package:hr_wazen/features/reports/presentation/cubits/reports_state.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/attendence_detailes_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/dashboard_item_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/files_widgets.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/finance_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/holidays_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/over_time_widget.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/permissions_widget.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/attendence_report_details_cubit.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';
import 'package:hr_wazen/shared/widgets/page_container.dart';

part 'reports_scene_content.dart';

@RoutePage()
class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ReportsCubit>()..fetchByItem(context, context.l10n.attendance),
      child: const ReportsSceneContent(),
    );
  }
}
