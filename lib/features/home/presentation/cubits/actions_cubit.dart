import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:injectable/injectable.dart';

@injectable
class ActionsCubit extends Cubit<ActionsState> {
  ActionsCubit(this.getDashboardFeedsUseCase, {required this.localStorage})
    : super(const ActionsState.initial());

  LocalStorage localStorage;
  final GetDashboardFeedsUseCase getDashboardFeedsUseCase;

  List<ActionsTypes> actions = [];

  Future<void> saveSelectionActions(List<ActionsTypes> newOrder) async {
    final actionIds = newOrder.map((action) => action.id).toList();
    final orderedActionString = actionIds.join('-');
    await localStorage.save(StorageKeys.savedActions, orderedActionString);
  }

  Future<void> getSavedAction() async {
    final localSavedOrder = await _getStoredActions();
    final orderedActions = _buildOrderedActions(localSavedOrder);
    final completeActionsList = _appendMissingActions(orderedActions);

    actions
      ..clear()
      ..addAll(completeActionsList);

    emit(ActionsState.loaded(actions));
    emit(const ActionsState.initial());
  }

  Future<List<int>?> _getStoredActions() async {
    final localSavedOrder = await localStorage.get(StorageKeys.savedActions);
    return localSavedOrder?.split('-').map(int.parse).toList();
  }

  List<ActionsTypes> _buildOrderedActions(List<int>? storedActionIds) {
    if (storedActionIds == null) {
      return ActionsTypes.values.toList();
    }
    return storedActionIds.map((id) {
      return ActionsTypes.values.firstWhere(
        (action) => action.id == id,
        orElse: () => ActionsTypes.values.first,
      );
    }).toList();
  }

  List<ActionsTypes> _appendMissingActions(List<ActionsTypes> orderedActions) {
    final missingActions = ActionsTypes.values.where(
      (action) => !orderedActions.contains(action),
    );
    return [...orderedActions, ...missingActions];
  }

  void reorderActions(List<ActionsTypes> newOrder) {
    emit(const ActionsState.initial());
    actions = _appendMissingActions(newOrder);
    saveSelectionActions(newOrder);
    emit(ActionsState.onSavedActions(actions));
    emit(const ActionsState.initial());
  }

  Future<void> loadData() async {
    final response = await getDashboardFeedsUseCase.execute(
      dashboardRequest: DashboardFeedsRequest.fromJson({}),
    );
    response.fold(
      (_) {
        emit(const ActionsState.initial());
      },
      (_) {
        emit(state);
      },
    );
  }

  void navigat() {
    emit(const ActionsState.initial());
  }

  @override
  void emit(ActionsState state) {
    if (isClosed) return;
    super.emit(state);
  }
}
