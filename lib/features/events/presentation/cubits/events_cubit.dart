import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'events_state.dart';

part 'events_cubit.freezed.dart';

class EventsCubit extends Cubit<EventsState> {
  EventsCubit() : super(const EventsState.initial());
}
