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

part 'timeline_state.dart';

part 'timeline_cubit.freezed.dart';

@injectable
class TimelineCubit extends Cubit<TimeLineState> {
  TimelineCubit(this.getTimeLineUseCase, this.updateTaskStatusUseCase)
    : super(const TimeLineState.initial());

  final GetTimeLineUseCase getTimeLineUseCase;
  final UpdateTaskStatusUseCase updateTaskStatusUseCase;

  TimeLineModel timeLineModel = const TimeLineModel();

  Future<void> loadTimeLine() async {
    emit(const TimeLineState.timeLineLoading());
    final response = await getTimeLineUseCase.execute();
    await response.fold(
      (failure) {
        emit(TimeLineState.timeLineLError(failure));
      },
      (success) async {
        if (success.data != null) {
          timeLineModel = success.data!;
          emit(TimeLineState.timeLineLLoaded(success.data!));
        } else {
          emit(const TimeLineState.timeLineLEmpty());
        }
      },
    );
  }

  Future<void> updateTaskData(TaskFormRequestModel request) async {
    emit(const TimeLineState.taskStatusUpdating());
    final response = await updateTaskStatusUseCase.execute(request);
    await response.fold(
      (failure) {
        emit(TimeLineState.taskStatusUpdateError(failure));
      },
      (success) async {
        if (success.data != null) {
          timeLineModel = timeLineModel.copyWith(task: success.data);
          emit(const TimeLineState.taskStatusUpdated());
          emit(TimeLineState.timeLineLLoaded(timeLineModel));
        } else {
          emit(
            TimeLineState.taskStatusUpdateError(
              AppExceptions(message: 'something wrong'),
            ),
          );
        }
      },
    );
  }
}
