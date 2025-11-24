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
  ) async {
    try {
      // final response = await _attendanceSource.getCurrentAttendance(date);
      return Right(ApiResponse(data: CurrentAttendanceModel.fromJson({
        "date": "2025-11-20",
        "shift_no": 2,
        "allow_breaks": 1,
        "allow_fingerprint_verification": 1,
        "allow_fingerprint_overtime": 1,
        "group_name": "مجموعة أ",
        "start_time_A": "06:59:00",
        "end_time_A": "13:59:00",
        "time_A": "",
        "breaks_first_period": [],
        "start_time_B": "14:00:00",
        "end_time_B": "17:00:00",
        "time_B": "17:00:00",
        "start_time_C": "16:00:00",
        "end_time_C": "19:00:00",
        "time_C": "18:00:00",
        "breaks_second_period": [
          {
            "start": "18:30:00",
            "end": ""
          }
        ],
        "start_time_D": "20:00:00",
        "end_time_D": "23:30:00",
        "time_D": "",
        "start_overtime": null,
        "end_overtime": null,
        "overtime_hours_minutes": null,
        "current_time": "B",
        "current_time_name": "انصراف فتره اولى"
      },)));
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
