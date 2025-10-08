import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/attendance/data/models/get_current_attendence_model.dart';
import 'package:hr_wazen/features/attendance/data/repository/attendance_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCurrentAttendenceUseCase {
  const GetCurrentAttendenceUseCase(this._attendanceRepository);

  final AttendanceRepository _attendanceRepository;

  Future<Either<AppExceptions, GetCurrentAttendenceModel>> execute({
    required String date,
  }) {
    return _attendanceRepository.getCurrentAttendance(date);
  }
}
