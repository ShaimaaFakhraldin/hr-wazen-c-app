part of 'timeline_cubit.dart';

@freezed
sealed class TimeLineState with _$TimeLineState {
  const factory TimeLineState.initial() = _Initial;

  // ---------------------------------------------------------------------------
  // 📬 Get HR Notifications
  // ---------------------------------------------------------------------------
  const factory TimeLineState.taskStatusUpdating() = _TaskStatusUpdating;

  const factory TimeLineState.taskStatusUpdated() = _TaskStatusUpdated;
  const factory TimeLineState.timeLineLoading() = _TimeLineLoading;

  const factory TimeLineState.timeLineLLoaded(TimeLineModel timeLineModel,
  ) = _TimeLineLLoaded;

  const factory TimeLineState.timeLineLEmpty() = _TimeLineLEmpty;

  const factory TimeLineState.timeLineLError(
    AppExceptions error,
  ) = _TimeLineLError;

  const factory TimeLineState.taskStatusUpdateError(
    AppExceptions error,
  ) = _TaskStatusUpdateError;
}
