import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/requests.dart';


abstract class RequestsRepository {
  Future<Either<AppExceptions, AllRequests>> getRequests();
  Future<Either<AppExceptions, PendingRequestsModel>>
  getPendingRequests(MyPaginatedRequestsData myPaginatedRequestsData);
  Future<Either<AppExceptions, AcceptedRequestsModel>>
  getAcceptedRequests(MyPaginatedRequestsData myPaginatedRequestsData);
  Future<Either<AppExceptions, RejectedRequestsModel>>
  getRejectedRequests(MyPaginatedRequestsData myPaginatedRequestsData);
}
