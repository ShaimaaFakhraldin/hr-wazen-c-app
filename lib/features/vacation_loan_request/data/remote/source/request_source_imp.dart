import 'package:hr_wazen/features/vacation_loan_request/vacation_loan_request.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: RequestSource)
class RequestSourceImpl implements RequestSource {
  RequestSourceImpl(this._requestService);

  final RequestService _requestService;

  @override
  Future<RequestResponse> setPostRequest(SendRequestData sendRequestData) {
    return _requestService.setRequestRequest(sendRequestData);
  }

  @override
  Future<VacationAndAttendanceModel> getAttendanceVacationData() {
    return _requestService.getAttendanceVacationData();
  }

}
