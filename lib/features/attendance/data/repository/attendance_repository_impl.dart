import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attend_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/models/current_attendance_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/attendance/data/remote/source/attendance_source.dart';
import 'package:hr_wazen/features/attendance/data/repository/attendance_repository.dart';

import 'package:injectable/injectable.dart';

@LazySingleton(as: AttendanceRepository)
class AttendanceRepositoryImpl implements AttendanceRepository {
  AttendanceRepositoryImpl(this._attendanceSource);

  final AttendanceSource _attendanceSource;

  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>> setAttendance(
    SetAttendenceForm setAttendenceFormData,
  ) async {
    try {
      final response = await _attendanceSource.setAttendance(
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
  Future<Either<AppExceptions, ApiResponse<CurrentAttendanceModel>>>
  getCurrentAttendance(
      String date,
    String time,
  ) async {
    try {
      final response = await _attendanceSource.getCurrentAttendance(date,time);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<AttendSummaryModel>>>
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
