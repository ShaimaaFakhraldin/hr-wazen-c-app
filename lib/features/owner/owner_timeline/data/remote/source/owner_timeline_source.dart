
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_project_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_task_data_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/project_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';

abstract class OwnerTimelineSource {
  Future<FinancialSummaryEntity> getOwnerFinancialSummary();
  Future<DashboardSummary> getOwnerDashBoardSummary(String date);
  Future<ActiveClosedProjectsModel>getActiveClosedProjects();
  Future<ProjectsProgressModel>getProjectsProgress();
  Future<GetGeneralAlertModel>getGeneralAlert();
  Future<GeneralApiResponseEntity> addGeneralAlert(
      AddGeneralAlertModel addGeneralModel
      );
  Future<ProjectResponseModel> createProject(
      AddProjectModel addProjectModel
      );
  Future<GetTaskDataModel> getTaskData();
  Future<AddTaskResponseModel> addTaskModel(
     AddTaskModel addTaskModel
      );
}
