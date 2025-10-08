import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attendance_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/attendance/data/remote/source/attendance_source.dart';
import 'package:hr_wazen/features/attendance/data/repository/attendance_repository.dart';

import 'package:injectable/injectable.dart';

@LazySingleton(as: AttendanceRepository)
class AttendanceRepositoryImpl implements AttendanceRepository {
  AttendanceRepositoryImpl(this._attendanceSource);

  final AttendanceSource _attendanceSource;

  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>> setAttendence(
    SetAttendenceForm setAttendenceFormData,
  ) async {
    try {
      final response = await _attendanceSource.setAttendence(
        setAttendenceFormData,
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>> setBreak(
    SetAttendenceForm setAttendenceForm,
  ) async {
    try {
      final response = await _attendanceSource.setBreak(setAttendenceForm);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GetCurrentAttendenceModel>> getCurrentAttendance(
    String date,
  ) async {
    try {
      final response = await _attendanceSource.getCurrentAddress(date);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<AttendanceSummaryModel>>>
  getAttendSummary(String date) async {
    try {
      final response = await _attendanceSource.getAttendSummary(date);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
