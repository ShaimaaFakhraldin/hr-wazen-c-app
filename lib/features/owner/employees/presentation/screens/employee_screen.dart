import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/chart_data_model.dart';
import 'package:hr_wazen/features/attendance/presentation/cubits/attendance_cubit.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';
import 'package:hr_wazen/features/owner/employees/employees.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/bottom_sheet_content_widget.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/chart_details_widget.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/chart_widget.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/employee_container_widget.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/employee_list_widget.dart';
import 'package:hr_wazen/features/owner/employees/presentation/widget/loading_list_employee.dart';
import 'package:hr_wazen/features/tasks/presentation/widgets/info/task_title_section_widget.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:hr_wazen/shared/input_fields/input_field.dart';
import 'package:hr_wazen/shared/owner_chart/finance_container_header.dart';
import 'package:hr_wazen/shared/owner_chart/home_chart_scetion.dart';
import 'package:hr_wazen/shared/project/main_body.dart';
import 'package:hr_wazen/shared/widgets/GenericDropdownWidget.dart';
import 'package:hr_wazen/shared/widgets/custom_action_app_bar.dart';
import 'package:hr_wazen/shared/widgets/custom_app_bar.dart';
import 'package:hr_wazen/shared/widgets/indicator_chart.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:skeletonizer/skeletonizer.dart';
part 'employee_screen_content.dart';
@RoutePage()
class EmployeeScreen extends StatelessWidget {
  const EmployeeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _EmployeeScrennContent();
  }
}

