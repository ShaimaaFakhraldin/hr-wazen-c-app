import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/home/domain/enums/action_types_enums.dart';

part 'actions_state.freezed.dart';

@freezed
class ActionsState with _$ActionsState {
  const factory ActionsState.initial() = _Initial;
  const factory ActionsState.openTask() = _OpenTask;

  const factory ActionsState.onActionsChangeOrder(ActionsTypes action) =
      _onActionsChangeOrder;

  const factory ActionsState.loaded(List<ActionsTypes> actions) = _Loaded;

  const factory ActionsState.onSavedActions(List<ActionsTypes> actions) =
      _onSavedActions;

  const factory ActionsState.onSavedActionsError() = _onSavedActionsError;
}
