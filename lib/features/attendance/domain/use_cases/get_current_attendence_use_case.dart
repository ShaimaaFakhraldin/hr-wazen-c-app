import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/attendance/data/models/current_attendance_model.dart';
import 'package:hr_wazen/features/attendance/data/repository/attendance_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCurrentAttendenceUseCase {
  const GetCurrentAttendenceUseCase(this._attendanceRepository);

  final AttendanceRepository _attendanceRepository;

  Future<Either<AppExceptions, ApiResponse<CurrentAttendanceModel>>> execute({
    required String date,
    required String time,
  }) {
    return _attendanceRepository.getCurrentAttendance(date,time);
  }
}
