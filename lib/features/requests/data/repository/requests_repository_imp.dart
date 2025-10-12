import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/requests.dart';

import 'package:injectable/injectable.dart';

@LazySingleton(as: RequestsRepository)
class RequestsRepositoryImpl implements RequestsRepository {
  RequestsRepositoryImpl(this._requestsSource);

  final RequestsSource _requestsSource;

  @override
  Future<Either<AppExceptions, AllRequests>>
  getRequests() async {
    try {
      final response = await _requestsSource.getRequests();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, PendingRequestsModel>>
  getPendingRequests(MyPaginatedRequestsData myPaginatedRequestsData) async {
    try {
      final response = await _requestsSource.getPendingRequests(myPaginatedRequestsData);
      print('hhhhhhhhhh');
      print(response);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, AcceptedRequestsModel>>
  getAcceptedRequests(MyPaginatedRequestsData myPaginatedRequestsData) async {
    try {
      final response = await _requestsSource.getAcceptedRequests(myPaginatedRequestsData);
      print('hhhhhhhhhh');
      print(response);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, RejectedRequestsModel>>
  getRejectedRequests(MyPaginatedRequestsData myPaginatedRequestsData) async {
    try {
      final response = await _requestsSource.getRejectedRequests(myPaginatedRequestsData);
      print('hhhhhhhhhh');
      print(response);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }
}
