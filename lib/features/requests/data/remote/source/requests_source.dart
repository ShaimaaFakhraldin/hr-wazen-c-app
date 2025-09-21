import 'package:hr_wazen/features/requests/requests.dart';

abstract class RequestsSource {
  Future<AllRequests> getRequests(
      );
  Future<PendingRequestsModel> getPendingRequests(
      MyPaginatedRequestsData myPaginatedRequestsData
      );

  Future<AcceptedRequestsModel> getAcceptedRequests(
      MyPaginatedRequestsData myPaginatedRequestsData
      );

  Future<RejectedRequestsModel> getRejectedRequests(
      MyPaginatedRequestsData myPaginatedRequestsData
      );
}
