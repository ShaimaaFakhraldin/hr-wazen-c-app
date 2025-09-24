import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/vacation_loan_request/vacation_loan_request.dart';


abstract class RequestRepository {
  Future<Either<AppExceptions, RequestResponse>>
  sendPostRequest(SendRequestData sendRequestData);

  Future<Either<AppExceptions, VacationAndAttendanceModel>>
  getAttendanceVacationData();
}
