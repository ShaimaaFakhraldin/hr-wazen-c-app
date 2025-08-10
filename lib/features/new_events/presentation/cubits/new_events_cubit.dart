import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'new_events_state.dart';
part 'new_events_cubit.freezed.dart';

class NewEventsCubit extends Cubit<NewEventsState> {
  NewEventsCubit() : super(const NewEventsState.initial());
}
