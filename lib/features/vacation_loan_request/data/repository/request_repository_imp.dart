import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/vacation_loan_request/vacation_loan_request.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: RequestRepository)
class RequestRepositoryImpl implements RequestRepository {
  RequestRepositoryImpl(this._requestSource);

  final RequestSource _requestSource;

  @override
  Future<Either<AppExceptions, RequestResponse>>
  sendPostRequest(SendRequestData sendRequestData) async {
    try {
      final response = await _requestSource.setPostRequest(sendRequestData);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, VacationAndAttendanceModel>>
  getAttendanceVacationData() async {
    try {
      final response = await _requestSource.getAttendanceVacationData();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }


}
