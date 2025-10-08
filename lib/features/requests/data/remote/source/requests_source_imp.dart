import 'package:hr_wazen/features/requests/requests.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: RequestsSource)
class RequestsSourceImpl implements RequestsSource {
  RequestsSourceImpl(this._requestsService);

  final RequestsService _requestsService;


  @override
  Future<AllRequests> getRequests() {
    return _requestsService.getRequests();
  }

  @override
  Future<PendingRequestsModel> getPendingRequests(
      MyPaginatedRequestsData myPaginatedRequestsData
      ) {
    return _requestsService.getPaginatedPendingRequests(myPaginatedRequestsData);
  }

  @override
  Future<AcceptedRequestsModel> getAcceptedRequests(
      MyPaginatedRequestsData myPaginatedRequestsData
      ) {
    return _requestsService.getPaginatedAcceptedRequests(myPaginatedRequestsData);
  }

  @override
  Future<RejectedRequestsModel> getRejectedRequests(
      MyPaginatedRequestsData myPaginatedRequestsData
      ) {
    return _requestsService.getPaginatedRejectedRequests(myPaginatedRequestsData);
  }
}
