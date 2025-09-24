import 'package:dio/dio.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'requests_service.g.dart';

@RestApi()
@injectable
abstract class RequestsService {
  @factoryMethod
  factory RequestsService(Dio dio) = _RequestsService;

  @GET(RequestsEndpoints.getRequests)
  Future<AllRequests> getRequests();

  @GET(RequestsEndpoints.getRequests)
  Future<PendingRequestsModel> getPaginatedPendingRequests(
      @Queries() MyPaginatedRequestsData myPaginatedRequestsData
      );

  @GET(RequestsEndpoints.getRequests)
  Future<AcceptedRequestsModel> getPaginatedAcceptedRequests(
      @Queries() MyPaginatedRequestsData myPaginatedRequestsData
      );

  @GET(RequestsEndpoints.getRequests)
  Future<RejectedRequestsModel> getPaginatedRejectedRequests(
      @Queries() MyPaginatedRequestsData myPaginatedRequestsData
      );
}
