part of 'requests_cubit.dart';

@freezed
sealed class RequestsState with _$RequestsState {
  const factory RequestsState.initial() = _Initial;
  const factory RequestsState.loading() = _Loading;
  const factory RequestsState.getAllRequests(
      AllRequests allRequestsModel) = _GetAllRequests;
  const factory RequestsState.getPendingRequests(PendingRequestsModel pendingRequests) = _PendingRequests;
  const factory RequestsState.getAcceptedRequests(AcceptedRequestsModel acceptedRequests) = _AcceptedRequests;
  const factory RequestsState.getRejectedRequests(RejectedRequestsModel rejectedRequests) = _RejectedRequests;
}
