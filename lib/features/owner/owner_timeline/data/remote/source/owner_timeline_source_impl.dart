
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_project_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_task_data_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/project_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OwnerTimelineSource)
class OwnerTimelineSourceImpl implements OwnerTimelineSource {
  OwnerTimelineSourceImpl(this._ownerTimelineService);

  final OwnerTimelineService _ownerTimelineService;

  @override
  Future<FinancialSummaryEntity> getOwnerFinancialSummary() {
   return _ownerTimelineService.getOwnerFinancialSummary();
  }
  @override
  Future<DashboardSummary> getOwnerDashBoardSummary(String date) {
    return _ownerTimelineService.getOwnerDashBoardSummary(date);
  }
  @override
  Future<ActiveClosedProjectsModel>getActiveClosedProjects(){
    return _ownerTimelineService.getActiveClosedProjects();
  }
  @override
  Future<ProjectsProgressModel>getProjectsProgress(){
    return _ownerTimelineService.getProjectsProgress();
  }

  @override
  Future<GetGeneralAlertModel> getGeneralAlert() {
  return _ownerTimelineService.getGeneralAlert();
  }

  @override
  Future<GeneralApiResponseEntity> addGeneralAlert(AddGeneralAlertModel addGeneralModel) {
    return _ownerTimelineService.addGeneralAlert(addGeneralModel);
  }

  @override
  Future<ProjectResponseModel> createProject(AddProjectModel addProjectModel) {
   return _ownerTimelineService.createProject(addProjectModel);
  }

  @override
  Future<GetTaskDataModel> getTaskData() {
    return _ownerTimelineService.getTaskData();
  }

  @override
  Future<AddTaskResponseModel> addTaskModel(AddTaskModel addTaskModel) {
   return _ownerTimelineService.addTaskModel(addTaskModel);
  }
}
