import 'package:dio/dio.dart';
import 'package:hr_wazen/features/vacation_loan_request/vacation_loan_request.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'request_service.g.dart';

@RestApi()
@injectable
abstract class RequestService {
  @factoryMethod
  factory RequestService(Dio dio) = _RequestService;

  @POST(RequestEndpoints.setRequest)
  Future<RequestResponse> setRequestRequest(
      @Body() SendRequestData sendRequestData
      );

  @GET(RequestEndpoints.getAttendanceAndVacationData)
  Future<VacationAndAttendanceModel> getAttendanceVacationData();

}
