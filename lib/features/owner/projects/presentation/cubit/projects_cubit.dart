import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

part 'projects_state.dart';
part 'projects_cubit.freezed.dart';
@injectable
class ProjectsCubit extends Cubit<ProjectsState> {
  ProjectsCubit(this._countUseCase,this._ownerTasksUseCase,this._getTasksSummaryUseCase)
      :super(const ProjectsState.initial());
  TasksCountUseCase _countUseCase;
  OwnerTasksUseCase _ownerTasksUseCase;
  GetTasksSummaryUseCase _getTasksSummaryUseCase;
  late TasksCountModel  tasksCountModel=const TasksCountModel(
    status: 'Not loaded',);
  void changeTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  void setLoading(bool value) {
    emit(state.copyWith(isLoading: value));
  }

  Future<void> getTasksCount({bool showLoader = true}) async {
    if (showLoader) {
      emit( state.copyWith(
        isLoadingTaskcount: true, error: null));
    }
    try {
      final response = await _countUseCase.execute();
      response.fold(
            (failure) => emit(
                state.copyWith(isLoadingTaskcount: false,
                error: failure.message)),
            (success) => emit(
                state.copyWith(isLoadingTaskcount: false,
                tasksCount: success.data)),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
  Future<void> getOwnerTasks({bool showLoader = true}) async {
    if (showLoader) {
      emit( state.copyWith(
        isLoadingTasksList: true, error: null));
    }
    try {
      final response = await _ownerTasksUseCase.execute();
      response.fold(
            (failure) => emit(
                state.copyWith(isLoadingTasksList: false,
                error: failure.message)),
            (success) => emit(
            state.copyWith(isLoadingTasksList: false,
                ownerTasks: success.data!)),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingTasksList: false, error: e.toString()));
    }
  }

  Future<void> getTasksSummary(bool inStart, {DateTime? datetime}) async {
    // final token = await localStorage.get(StorageKeys.token);
    // if (token != null) {
      await _loadTasksSummary(inStart, datetime: datetime);
    // } else {
    //   TasksCountModel   tasksCountModel = const TasksCountModel(status: 'Not loaded');
    //   emit(AttendanceState.attendSummaryLoaded(attendanceSummaryModel));
    // }
  }

  Future<void> _loadTasksSummary(bool inStart, {DateTime? datetime}) async {
    try {
      final now = DateTime.now();
      final formattedDate = DateFormat('yyyy-MM').format(datetime ?? now);
      if (!inStart) emit( state.copyWith(tasksSummaryLoading:true));

      final result = await  _getTasksSummaryUseCase.execute(formattedDate);

      result.fold(
            (failure) {
              tasksCountModel = const TasksCountModel(status: 'error');
          emit(
              state.copyWith(tasksSummaryError:
              AppExceptions(message: failure.message)));

        },
            (response) {
          if (response.data != null) {
            tasksCountModel = response.copyWith(status: 'Loaded');
            emit(state.copyWith(tasksSummarySuccess:tasksCountModel));
          } else {
            emit(
              state.copyWith(tasksSummaryError:
                AppExceptions(message: 'No data'),
              ),
            );
          }
        },
      );
    } catch (e) {
      emit(
          state.copyWith(tasksSummaryError:
          AppExceptions(message: e.toString()),
        ),
      );
    }
  }

}
