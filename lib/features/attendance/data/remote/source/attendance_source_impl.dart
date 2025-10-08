import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/attendance/data/models/attendance_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/attendance/data/remote/services/attendance_service.dart';
import 'package:hr_wazen/features/attendance/data/remote/source/attendance_source.dart';

import 'package:injectable/injectable.dart';

@Injectable(as: AttendanceSource)
class AttendanceSourceImpl implements AttendanceSource {
  AttendanceSourceImpl(this._attendanceService);

  final AttendanceService _attendanceService;

  @override
  Future<ApiResponse<AttendanceSummaryModel>> getAttendSummary(
    String date,
  ) {
    return _attendanceService.getAttendSummary(date);
  }

  @override
  Future<GeneralApiResponseEntity> setAttendence(
    SetAttendenceForm setAttendenceFormData,
  ) {
    return _attendanceService.setAttendence(setAttendenceFormData);
  }

  @override
  Future<GeneralApiResponseEntity> setBreak(
    SetAttendenceForm setAttendenceFormData,
  ) {
    return _attendanceService.setBreak(setAttendenceFormData);
  }

  @override
  Future<GetCurrentAttendenceModel> getCurrentAddress(String date) {
    return _attendanceService.getCurrentAttendence(date);
  }
}
