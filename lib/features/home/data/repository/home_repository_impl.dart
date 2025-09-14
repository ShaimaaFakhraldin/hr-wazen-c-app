import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/home/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: HomeRepository)
class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._homeSource);

  final HomeSource _homeSource;

  @override
  Future<Either<AppExceptions, PaginatedResponse<List<String>>>>
  getDashboardFeeds(DashboardFeedsRequest dashboardRequest) async {
    try {
      final response = await _homeSource.getDashboardFeeds(dashboardRequest);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>> setAttendence(
    SetAttendenceForm setAttendenceFormData,
  ) async {
    try {
      final response = await _homeSource.setAttendence(setAttendenceFormData);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>> setBreak(SetAttendenceForm setAttendenceForm) async {
    try {
      final response = await _homeSource.setBreak(setAttendenceForm);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GetCurrentAttendenceModel>> getCurrentAttendance(String date) async {
    try {
      final response = await _homeSource.getCurrentAddress(date);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
