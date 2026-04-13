import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_task_data_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/project_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';

part 'owner_timeline_state.freezed.dart';


@freezed
abstract class OwnerTimelineState with _$OwnerTimelineState {
  const factory OwnerTimelineState({
    @Default(0) int selectedIndex,
    @Default(false) bool isLoading,
    String? error,
    FinancialSummaryEntityData? summaryData,
    DashboardSummary? dashboardSummaryData,
    @Default(false) bool isDashboardSummaryLoading,
    ActiveClosedProjectsModelData? activeCloseData,
    @Default(false) bool isActiveClosedLoading,
    List<ProjectsProgressModelData>? projectProgressData,
     GetGeneralAlertModelData?  generalAlertModel,
    @Default(false) bool isProjectProgressLoading,
    String? success,
   @Default(false) bool isSendingAlert,
    @Default(false) bool isSendingProject,
    @Default([]) List<ActiveClosedProjectsModelDataList?>filteredProjects,
    @Default([]) List<ProjectsProgressModelData?>filteredGeneralActivity,
    @Default(false) bool isFiltering,
    ProjectResponseModel? projectResponseModel,
    GetTaskDataModelData?  taskDataModel,

  }) = _OwnerTimelineState;
}