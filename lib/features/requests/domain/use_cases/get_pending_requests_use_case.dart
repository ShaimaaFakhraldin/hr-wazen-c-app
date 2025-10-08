import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/data/models/my_paginated_requests_data.dart';
import 'package:hr_wazen/features/requests/data/models/pending_requests_model.dart';
import 'package:hr_wazen/features/requests/data/repository/requests_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetPendingRequestsUseCase {
  const GetPendingRequestsUseCase(this._requestsRepository);

  final RequestsRepository _requestsRepository;

  Future<Either<AppExceptions, PendingRequestsModel>>
  execute({
    required  MyPaginatedRequestsData myPaginatedRequestsData,
  }) {
    return _requestsRepository.getPendingRequests(myPaginatedRequestsData);
  }
}
