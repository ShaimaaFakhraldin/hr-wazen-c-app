import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/events/data/models/events_model.dart';
import 'package:hr_wazen/features/events/domain/use_cases/get_events_list_use_case.dart';
import 'package:hr_wazen/features/events/domain/use_cases/set_event_as_seen_use_case.dart';
import 'package:injectable/injectable.dart';

part 'event_state.dart';
part 'events_cubit.freezed.dart';

@injectable
class EventCubit extends Cubit<EventState> {
  EventCubit(
    this.getEventsListUseCase,
    this.eventSetAsSeenUseCase,
  ) : super(const EventState.initial());

  final GetEventsListUseCase getEventsListUseCase;
  final EventSetAsSeenUseCase eventSetAsSeenUseCase;

  List<EventsModel> events = [];

  // ---------------------------------------------------------------------------
  // 📬 Load all events
  // ---------------------------------------------------------------------------
  Future<void> loadEventsList() async {
    emit(const EventState.eventsListLoading());
    final response = await getEventsListUseCase.execute();
    await response.fold(
      (failure) {
        emit(EventState.eventsListError(failure));
      },
      (success) async {
        if (success.data != null && success.data!.isNotEmpty) {
          events = success.data!;
          emit(EventState.eventsListLoaded(success.data!));
        } else {
          emit(const EventState.eventsListEmpty());
        }
      },
    );
  }

  // ---------------------------------------------------------------------------
  // ✅ Mark a single event as seen
  // ---------------------------------------------------------------------------
  Future<void> markEventAsSeen(String id) async {
    emit(const EventState.setSeenLoading());

    final response = await eventSetAsSeenUseCase.execute({'id': id});

    response.fold(
      (failure) => emit(EventState.setSeenError(failure)),
      (_) async {
        // update local list
        events = events.map((n) {
          if (n.id.toString() == id) {
            return n.copyWith(isSeen: true);
          }
          return n;
        }).toList();

        emit(const EventState.setSeenSuccess());
        emit(EventState.eventsListLoaded(events));
      },
    );
  }
}
