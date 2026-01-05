
import 'package:dio/dio.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_project_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_task_data_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/project_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/projects_progress_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'owner_timeline_service.g.dart';

@RestApi()
@injectable
abstract class OwnerTimelineService {
  @factoryMethod
  factory OwnerTimelineService(Dio dio) = _OwnerTimelineService;

  @GET(OwnerTimelineEndpoint.getFinancialSummary)
  Future<FinancialSummaryEntity> getOwnerFinancialSummary( );
  @GET(OwnerTimelineEndpoint.getDashBoardSummary)
  Future<DashboardSummary> getOwnerDashBoardSummary(
      @Query('date') String date,
      );
  @GET(OwnerTimelineEndpoint.getActiveClosedProjects)
  Future<ActiveClosedProjectsModel> getActiveClosedProjects( );
  @GET(OwnerTimelineEndpoint.getProjectsProgress)
  Future<ProjectsProgressModel> getProjectsProgress( );

  @GET(OwnerTimelineEndpoint.getGeneralAlert)
  Future<GetGeneralAlertModel> getGeneralAlert( );

  @POST(OwnerTimelineEndpoint.addGeneralAlert)
  Future<GeneralApiResponseEntity> addGeneralAlert(
      @Body() AddGeneralAlertModel addGeneralModel
      );
  @POST(OwnerTimelineEndpoint.createProject)
  Future<ProjectResponseModel> createProject(
      @Body() AddProjectModel addProjectModel
      );

  @GET(OwnerTimelineEndpoint.getTaskData)
  Future<GetTaskDataModel> getTaskData();

  @POST(OwnerTimelineEndpoint.addTaskData)
  Future<AddTaskResponseModel> addTaskModel(
      @Body() AddTaskModel addTaskModel
      );
}
