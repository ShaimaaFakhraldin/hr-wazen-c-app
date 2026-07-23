

import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/projects/projects.dart';
import 'package:hr_wazen/features/tasks/data/models/task_model.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProjectsRepository)
class ProjectsRepositoryImpl implements ProjectsRepository {
  ProjectsRepositoryImpl(this._projectsSource);

  final ProjectsSource _projectsSource;

  @override
  Future<Either<AppExceptions, TasksCountModel>> getTasksCount()async {
    try {
      final response = await _projectsSource.getTasksCount(
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<List<TaskModel>>>> getOwnerTasks()async {
    try {
      final response = await _projectsSource.getOwnerTasks(
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<List<TaskModel>>>>
  getOwnerTasksByDate(String date, String stage)async {
    try {
      final response = await _projectsSource.getOwnerTasksByDate(
      date,stage);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions,TasksCountModel>>
  getTasksSummary(String date) async {
    try {
      final response = await _projectsSource.getTasksSummary(date);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<TaskModel>>> getTaskDetails(
      int id) async {
    try {
      final response = await _projectsSource.getTaskDetails(id);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
