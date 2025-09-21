
import 'package:hr_wazen/features/vacation_loan_request/vacation_loan_request.dart';

abstract class RequestSource {

  Future<RequestResponse> setPostRequest(
      SendRequestData sendRequestData
      );

  Future<VacationAndAttendanceModel> getAttendanceVacationData();
}
