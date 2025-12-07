import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attend_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/models/current_attendance_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';

abstract class AttendanceRepository {
  Future<Either<AppExceptions, GeneralApiResponseEntity>> setAttendance(
    SetAttendenceForm setAttendenceForm,
  );

  Future<Either<AppExceptions, GeneralApiResponseEntity>> setBreak(
    SetAttendenceForm setAttendenceForm,
  );

  Future<Either<AppExceptions, ApiResponse<CurrentAttendanceModel>>>
  getCurrentAttendance(
      String date,
      String time,
  );

  Future<Either<AppExceptions, ApiResponse<AttendSummaryModel>>>
  getAttendSummary(
    String date,
  );
}
