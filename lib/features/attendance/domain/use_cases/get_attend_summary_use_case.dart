import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/attendance/data/models/attendance_summary_model.dart';
import 'package:hr_wazen/features/attendance/data/repository/attendance_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAttendSummaryUseCase {
  const GetAttendSummaryUseCase(this._attendanceRepository);

  final AttendanceRepository _attendanceRepository;

  Future<Either<AppExceptions, ApiResponse<AttendanceSummaryModel>>> execute(
    String date,
  ) {
    return _attendanceRepository.getAttendSummary(date);
  }
}
