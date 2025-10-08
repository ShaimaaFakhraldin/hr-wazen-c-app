import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/core/local/storage_keys.dart';
import 'package:hr_wazen/features/notification/data/models/notification_model.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/get_hr_notifications_use_case.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/set_mark_all_as_seen_use_case.dart';
import 'package:hr_wazen/features/notification/domain/use_cases/set_mark_as_seen_use_case.dart';
import 'package:hr_wazen/features/timeline/data/models/time_line_model.dart';
import 'package:hr_wazen/features/timeline/domain/use_cases/get_dashboard_feeds_use_case.dart';
import 'package:injectable/injectable.dart';

part 'timeline_state.dart';

part 'timeline_cubit.freezed.dart';

@injectable
class TimelineCubit extends Cubit<TimeLineState> {
  TimelineCubit(
    this.getDashboardFeedsUseCase,

    this.localStorage,
  ) : super(const TimeLineState.initial());

  final GetDashboardFeedsUseCase getDashboardFeedsUseCase;
  final LocalStorage localStorage;
  TimeLineModel timeline = const TimeLineModel();

  Future<void> loadTimeLine() async {
    emit(const TimeLineState.timeLineLoading());
    final response = await getDashboardFeedsUseCase.execute();
    await response.fold(
      (failure) {
        emit(TimeLineState.timeLineLError(failure));
      },
      (success) async {
        if (success.data != null) {
          timeline = success.data!;
          emit(TimeLineState.timeLineLLoaded(success.data!));
        } else {
          emit(const TimeLineState.timeLineLEmpty());
        }
      },
    );
  }
}
