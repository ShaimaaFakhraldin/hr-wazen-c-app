import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/core/local/storage_keys.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/get_hr_notifications_use_case.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/set_mark_all_as_seen_use_case.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/set_mark_as_seen_use_case.dart';
import 'package:hr_wazen/features/tasks/data/models/task_form_request_model.dart';
import 'package:hr_wazen/features/tasks/domain/use_cases/update_task_status_use_case.dart';
import 'package:hr_wazen/features/timeline/data/models/time_line_model.dart';
import 'package:hr_wazen/features/timeline/domain/use_cases/get_time_line_use_case.dart';
import 'package:injectable/injectable.dart';

part 'dashboard_reports_state.dart';

part 'dashboard_reports_cubit.freezed.dart';

@injectable
class DashboardReportsCubit extends Cubit<DashboardReportsState> {
  DashboardReportsCubit() : super(const DashboardReportsState.initial());
}
