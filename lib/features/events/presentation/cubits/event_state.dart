part of 'events_cubit.dart';

@freezed
sealed class EventState with _$EventState {
  const factory EventState.initial() = _Initial;

  const factory EventState.eventsListLoading() = _EventsListLoading;

  const factory EventState.eventsListLoaded(List<EventsModel> events) =
      _EventsListLoaded;

  const factory EventState.eventsListEmpty() = _EventsListEmpty;

  const factory EventState.eventsListError(AppExceptions error) =
      _EventsListError;

  const factory EventState.setSeenLoading() = _SetSeenLoading;

  const factory EventState.setSeenSuccess() = _SetSeenSuccess;

  const factory EventState.setSeenError(AppExceptions error) = _SetSeenError;
}
