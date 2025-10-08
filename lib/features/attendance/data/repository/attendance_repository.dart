import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attendance_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';

abstract class AttendanceRepository {
  Future<Either<AppExceptions, GeneralApiResponseEntity>> setAttendence(
    SetAttendenceForm setAttendenceForm,
  );

  Future<Either<AppExceptions, GeneralApiResponseEntity>> setBreak(
    SetAttendenceForm setAttendenceForm,
  );

  Future<Either<AppExceptions, GetCurrentAttendenceModel>> getCurrentAttendance(
    String date,
  );

  Future<Either<AppExceptions, ApiResponse<AttendanceSummaryModel>>>
  getAttendSummary(
    String date,
  );
}
