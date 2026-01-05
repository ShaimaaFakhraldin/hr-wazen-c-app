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
import 'package:injectable/injectable.dart';

@LazySingleton(as: OwnerTimelineRepository)
class OwnerTimelineRepositoryImpl implements OwnerTimelineRepository {
  OwnerTimelineRepositoryImpl(this._ownerTimelineSource);

  final OwnerTimelineSource _ownerTimelineSource;

  @override
  Future<Either<AppExceptions, FinancialSummaryEntity>> getOwnerFinancialSummary()async {
    try {
      final response = await _ownerTimelineSource
          .getOwnerFinancialSummary(
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, DashboardSummary>> getOwnerDashBoardSummary(
      String date)async {
    try {
      final response = await _ownerTimelineSource
          .getOwnerDashBoardSummary(date);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }
  @override
  Future<Either<AppExceptions,ActiveClosedProjectsModel>>getActiveClosedProjects()
  async {
    try{
      final response=await _ownerTimelineSource.getActiveClosedProjects();
      return right(response);
    }
    catch(e){
      final exception=AppExceptions(message: e.toString());
      return left(exception);
    }
  }
  @override
  Future<Either<AppExceptions,ProjectsProgressModel>>
  getProjectsProgress()
  async {
    try{
      final response=await _ownerTimelineSource.getProjectsProgress();
      return right(response);
    }
    catch(e){
      final exception=AppExceptions(message: e.toString());
      return left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GetGeneralAlertModel>> getGeneralAlert() async {
    try{
      final response=await _ownerTimelineSource.getGeneralAlert();
      return right(response);
    }
    catch(e){
      final exception=AppExceptions(message: e.toString());
      return left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>> addGeneralAlert(AddGeneralAlertModel addGeneralModel) async {
    try{
      final response=await _ownerTimelineSource.addGeneralAlert(addGeneralModel);
      return right(response);
    }
    catch(e){
      final exception=AppExceptions(message: e.toString());
      return left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ProjectResponseModel>> createProject(AddProjectModel addProjectModel) async{
    try{
      final response=await _ownerTimelineSource.createProject(addProjectModel);
      return right(response);
    }
    catch(e){
      final exception=AppExceptions(message: e.toString());
      return left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GetTaskDataModel>> getTaskData() async {
      try{
        final response=await _ownerTimelineSource.getTaskData();
        return right(response);
      }
      catch(e){
        final exception=AppExceptions(message: e.toString());
        return left(exception);
      }
  }

  @override
  Future<Either<AppExceptions, AddTaskResponseModel>> addTaskModel(AddTaskModel addTaskModel)  async{
    try{
      final response=await _ownerTimelineSource.addTaskModel(addTaskModel);
      return right(response);
    }
    catch(e){
      final exception=AppExceptions(message: e.toString());
      return left(exception);
    }
  }

}
