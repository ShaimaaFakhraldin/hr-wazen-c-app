import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_project_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/add_task_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_general_alert_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/get_task_data_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/data/model/project_response_model.dart';
import 'package:hr_wazen/features/owner/owner_timeline/owner_timeline.dart';

abstract class OwnerTimelineRepository {


  Future<Either<AppExceptions, FinancialSummaryEntity>> getOwnerFinancialSummary(
      );

  Future<Either<AppExceptions, DashboardSummary>> getOwnerDashBoardSummary(
      String date);
  Future<Either<AppExceptions,ProjectsProgressModel>>
  getProjectsProgress();
  Future<Either<AppExceptions,ActiveClosedProjectsModel>>
  getActiveClosedProjects();
  Future<Either<AppExceptions,GetGeneralAlertModel>>
  getGeneralAlert();
  Future<Either<AppExceptions,GeneralApiResponseEntity>>addGeneralAlert(
      AddGeneralAlertModel addGeneralModel
      );
  Future<Either<AppExceptions,ProjectResponseModel>>createProject(
      AddProjectModel addProjectModel
      );

  Future<Either<AppExceptions,GetTaskDataModel>>
  getTaskData();

  Future<Either<AppExceptions,AddTaskResponseModel>>addTaskModel(
      AddTaskModel addTaskModel
      );
}
