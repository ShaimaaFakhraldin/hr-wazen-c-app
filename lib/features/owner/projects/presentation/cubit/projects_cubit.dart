import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/config/constants/app_constants.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';

part 'projects_state.dart';
part 'projects_cubit.freezed.dart';
@injectable
class ProjectsCubit extends Cubit<ProjectsState> {
  ProjectsCubit(this._countUseCase,this._ownerTasksUseCase,
      this._getTasksSummaryUseCase,this._ownerTasksByDateUseCase,
      this._getTaskDetailsUseCase)
      :super(const ProjectsState.initial());
  TasksCountUseCase _countUseCase;
  OwnerTasksUseCase _ownerTasksUseCase;
  GetTasksSummaryUseCase _getTasksSummaryUseCase;
  OwnerTasksByDateUseCase _ownerTasksByDateUseCase;
  GetTaskDetailsUseCase _getTaskDetailsUseCase;
  late TasksCountModel  tasksCountModel=const TasksCountModel(
    status: 'Not loaded',);


  List<TaskModel> _allTasks = [];
  DateTime _selectedDate = DateTime.now();
  List<TaskModel> get allTasks => _allTasks;
  DateTime get selectedDate => _selectedDate;

  void changeTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
  void setLoading(bool value) {
    emit(state.copyWith(isLoading: value));
  }
  void toggleCalendar() {
    emit(state.copyWith(showCalendar: !state.showCalendar));
  }


  Future<void> onDateSelected(DateTime date,String stage,
       {bool withLoading = false}) async {
    _selectedDate = date;
    emit(state.copyWith(
      dateSelected:_selectedDate,
      isLoadingTasksList: true,
    ));
    try{
      final formattedDate = DateFormat('yyyy-MM-dd').format(_selectedDate);
      final response =
      await _ownerTasksByDateUseCase.execute(formattedDate,stage);
      response.fold(
            (failure) => emit(
            state.copyWith(isLoadingTasksList: false,
                error: failure.message)),
            (success) {
              _allTasks = success.data ?? [];
              emit(state.copyWith(isLoadingTasksList: false,
                ownerTasks: allTasks));}
      );
    } catch (e) {
      emit(state.copyWith(isLoadingTasksList: false, error: e.toString()));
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
              (success) {
            _allTasks =success.data ?? [];
            emit(state.copyWith(isLoadingTasksList: false,
                ownerTasks:_allTasks ));
          }
      );
    } catch (e) {
      emit(state.copyWith(isLoadingTasksList: false, error: e.toString()));
    }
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
  Future<void> getTaskDetails(int id) async {
    emit(state.copyWith(isLoadingTaskDetails: true, taskDetailsError: null));
    try {
      final response = await _getTaskDetailsUseCase.execute(id);
      response.fold(
            (failure) => emit(state.copyWith(
            isLoadingTaskDetails: false, taskDetailsError: failure)),
            (success) => emit(state.copyWith(
            isLoadingTaskDetails: false, taskDetails: success.data)),
      );
    } catch (e) {
      emit(state.copyWith(
          isLoadingTaskDetails: false,
          taskDetailsError: AppExceptions(message: e.toString())));
    }
  }

  Future<void> getTasksSummary(bool inStart, {DateTime? datetime}) async {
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
