import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/reports/data/models/reports_data_model.dart';
import 'package:hr_wazen/features/reports/presentation/widgets/loading_widget.dart';
import 'package:hr_wazen/features/reports/reports.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/holiday_report_details_cubit.dart';
import 'package:hr_wazen/features/reports_details/presentation/cubit/permission_report_details_cubit.dart';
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
