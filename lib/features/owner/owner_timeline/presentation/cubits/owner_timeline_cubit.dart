import 'package:bloc/bloc.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_project_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/domain/use_cases/add_general_alert_use_case.dart';
import 'package:hr_wazen/features/owner/owner_timeline/domain/use_cases/add_task_use_case.dart';
import 'package:hr_wazen/features/owner/owner_timeline/domain/use_cases/create_project_use_case.dart';
import 'package:hr_wazen/features/owner/owner_timeline/domain/use_cases/get_general_alert_use_case.dart';
import 'package:hr_wazen/features/owner/owner_timeline/domain/use_cases/get_task_data_use_case.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:hr_wazen/features/owner/projects/presentation/cubit/projects_cubit.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
@injectable
class OwnerTimelineCubit extends Cubit<OwnerTimelineState> {
  OwnerTimelineCubit(this._ownerTimelineRepository,
      this._dashboardSummaryUseCase,
      this._activeClosedProjectsUseCase,
      this._projectsProgressUseCase,
      this._generalAlertUseCase, this._addGeneralAlertUseCase,
      this._createProjectUseCase, this._getTaskDataUseCase,
      this._addTaskUseCase,
      this._projectsCubit) : super(const OwnerTimelineState());
  final GetFinancialSummaryUseCase _ownerTimelineRepository;
  final GetDashboardSummaryUseCase _dashboardSummaryUseCase;
  final GetActiveClosedProjectsUseCase _activeClosedProjectsUseCase;
  final GetProjectsProgressUseCase _projectsProgressUseCase;
  final GetGeneralAlertUseCase _generalAlertUseCase;
   final AddGeneralAlertUseCase _addGeneralAlertUseCase;
   final CreateProjectUseCase _createProjectUseCase;
   final GetTaskDataUseCase _getTaskDataUseCase;
   final AddTaskUseCase _addTaskUseCase;
  final ProjectsCubit _projectsCubit;
  DashboardSummary dashboardSummary = const DashboardSummary(
    status: 'Not loaded',
  );
  void changeTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }

  void setLoading(bool value) {
    emit(state.copyWith(isLoading: value));
  }

  Future<void> getOwnerFinancialSummary({bool showLoader = true}) async {
    if (showLoader) emit(state.copyWith(isLoading: true, error: null));
    try {
      final response = await _ownerTimelineRepository.execute();
      response.fold(
            (failure) => emit(state.copyWith(isLoading: false,
                error: failure.message)),
            (success) => emit(state.copyWith(isLoading: false,
                summaryData: success.data )),
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> getOwnerDashboardSummary(bool showLoader,{DateTime? datetime})
  async {
    if (showLoader) {
      emit(state.copyWith(
        isDashboardSummaryLoading: true,
        error: null));
    }
    try {
      final now = DateTime.now();
      final formattedDate = DateFormat('yyyy-MM').format(datetime ?? now);
      final response = await _dashboardSummaryUseCase.execute(formattedDate);
      response.fold(
            (failure) {
              dashboardSummary=const DashboardSummary(status: 'error');
              emit(state.copyWith(
                error: failure.message));},
            (success) {
              if (success.data != null) {
                dashboardSummary = success.copyWith(status: 'Loaded');
                emit(state.copyWith(
                  dashboardSummaryData: dashboardSummary,
                ));
              } else {
                emit(state.copyWith(error: ''));
              }
            } );
    } catch (e) {
      emit(state.copyWith( error: e.toString()));
    }
  }

  Future<void> getActiveClosedProjects({bool showLoader = true}) async {
    if (showLoader) {
        emit(state.copyWith(isActiveClosedLoading: true,
        error: null));
    }
    try {
      final response = await _activeClosedProjectsUseCase.execute();
      response.fold(
            (failure) => emit(state.copyWith(isActiveClosedLoading: false,
                error: failure.message)),
            (success) {
              emit(state.copyWith(isActiveClosedLoading: false,
                activeCloseData: success.data,
                filteredProjects: success.data?.list ?? [],));
            },

      );
      print('filterdProject:::${state.filteredProjects}');
    } catch (e) {
      emit(state.copyWith(isActiveClosedLoading: false, error: e.toString()));
    }
  }
  Future<void> getProjectProgress({bool showLoader = true}) async {
    if (showLoader) {
      emit(state.copyWith(isProjectProgressLoading: true,
          error: null));
    }
    try {
      final response = await _projectsProgressUseCase.execute();
      response.fold(
            (failure) => emit(state.copyWith(isProjectProgressLoading: false,
            error: failure.message)),
            (success) => emit(state.copyWith(isProjectProgressLoading: false,
                projectProgressData: success.data,
                filteredGeneralActivity:success.data??[]
            )),
      );
    } catch (e) {
      emit(state.copyWith(isProjectProgressLoading: false, error: e.toString()));
    }
  }

  Future<void> getGeneralAlertData({bool showLoader = true }) async {
    if (showLoader) {
      emit(state.copyWith(isLoading: true,
          error: null));
    }
    try {
      print('enter Geeral Alert');
      final response = await _generalAlertUseCase.execute();
      response.fold(
            (failure) => emit(state.copyWith(isLoading: false,
            error: failure.message)),
            (success)  {
              print('generalAlertModel${success.data}');
              emit(state.copyWith(isLoading: false,
                  generalAlertModel: success.data));
            }
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> sendGeneralAlert({
    required String eventNameAr,
    String? eventNameEn,
    String? startDate,
    String? endDate,
    required int eventType,
    required String description,
    required List<int?> employees,
    int status = 1,
  }) async {
    emit(state.copyWith(isSendingAlert: true, error: null, success: null));

    try {
      final addModel = AddGeneralAlertModel(
        eventNameAr: eventNameAr,
        eventNameEn: eventNameEn,
        startDate: startDate,
        endDate: endDate,
        eventType: eventType,
        description: description,
        employees: employees,
        status: status,
      );

      final response = await _addGeneralAlertUseCase.execute(addModel);

      response.fold(
            (failure) {
          emit(state.copyWith(
            isSendingAlert: false,
            error: failure.message,
          ));
        },
            (success) {
          emit(state.copyWith(
            isSendingAlert: false,
            success: success.message,
          ));
        },
      );
    } catch (e) {
      emit(state.copyWith(
        isSendingAlert: false,
        error: e.toString(),
      ));
    }
  }
  Future<void> createProject({
    required String name,
    String? description,
    String? startDate,
    String? endDate,
    bool? private = false,
  }) async {
    emit(state.copyWith(isSendingProject: true, error: null, success: null));

    try {
      final addModel = AddProjectModel(
        name: name,
        startDate: startDate,
        endDate: endDate,
        description: description,
        private: private

      );

      final response = await _createProjectUseCase.execute(addModel);

      response.fold(
            (failure) {
          emit(state.copyWith(
            isSendingProject: false,
            error: failure.message,
          ));
        },
            (success) {
          emit(state.copyWith(
            isSendingProject: false,
            success: success.message,
          ));
        },
      );
    } catch (e) {
      emit(state.copyWith(
        isSendingProject: false,
        error: e.toString(),
      ));
    }
  }
  void searchProjects(String query) {
    final allProjects = state.activeCloseData?.list ?? [];

    if (query.isEmpty) {
      emit(state.copyWith(filteredProjects: allProjects));
      return;
    }
    final filtered = allProjects.where((project) {
      final name = project?.name?.toLowerCase() ?? '';
      final id = project?.id.toString() ??'';
      final searchInput = query.toLowerCase();

      return name.contains(searchInput) || id.contains(searchInput);
    }).toList();

    emit(state.copyWith(filteredProjects: filtered));
  }
  void searchGeneralActivity(String query) {
    final allProjects = state.projectProgressData ?? [];

    if (query.isEmpty) {
      emit(state.copyWith(filteredGeneralActivity: allProjects));
      return;
    }

    final searchInput = query.toLowerCase();

    final filtered = allProjects.where((project) {
      final name = project.name?.toLowerCase() ?? '';
      final id = project.id?.toString() ?? ''; // تأكدي من التعامل مع الـ null هنا

      return name.contains(searchInput) || id.contains(searchInput);
    }).toList();
    print("Searching for: $query");
    print("Found items: ${filtered.length}");
    emit(state.copyWith(filteredGeneralActivity: filtered));
  }
  void filterProjectsByStatus(String status) async {
    emit(state.copyWith(isFiltering: true));
    await Future.delayed(const Duration(milliseconds: 500));

    final allProjects = state.activeCloseData?.list ?? [];
    List<ActiveClosedProjectsModelDataList?> filtered;

    if (status == 'Active' || status == 'Closed') {
      filtered =
          allProjects.where((p) => p?.status?.toLowerCase()
              == status.toLowerCase()).toList();
    } else {
      filtered = allProjects;
    }
    emit(state.copyWith(
      filteredProjects: filtered,
      isFiltering: false,
    ));
  }





  Future<void> getTaskData({bool showLoader = true }) async {
    if (showLoader) {
      emit(state.copyWith(isLoading: true,
          error: null));
    }
    try {
      print('enter get task data model');
      final response = await _getTaskDataUseCase.execute();
      response.fold(
              (failure) => emit(state.copyWith(isLoading: false,
              error: failure.message)),
              (success)  {
            print('task data Model ${success.data}');
            emit(state.copyWith(isLoading: false,
                taskDataModel: success.data));
          }
      );
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }


  Future<void> addTask({
    required int projectId,
    String? title,
    String? description,
    required List<int?> assignees,
    String? dueDate,
    String? priority,
     int? stageId,

  }) async {
    emit(state.copyWith(isSendingAlert: true, error: null, success: null));

    try {
      final addModel = AddTaskModel(
      projectId: projectId,
        title: title,
        description: description,
        assignees: assignees,
        dueDate: dueDate,
        priority: priority,
        stageId: stageId
      );

      final response = await _addTaskUseCase.execute(addModel);

      response.fold(
            (failure) {
          emit(state.copyWith(
            isSendingAlert: false,
            error: failure.message,
          ));
        },
            (success) {
          emit(state.copyWith(
            isSendingAlert: false,
            success: success.message,
          ));
          _projectsCubit.getOwnerTasks(); // ✅
          emit(state.copyWith(success: null, error: null));
        },
      );
    } catch (e) {
      emit(state.copyWith(
        isSendingAlert: false,
        error: e.toString(),
      ));
    }
  }
}
