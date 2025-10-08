import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/requests.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetAcceptedRequestsUseCase {
  const GetAcceptedRequestsUseCase(this._requestsRepository);

  final RequestsRepository _requestsRepository;

  Future<Either<AppExceptions, AcceptedRequestsModel>>
  execute({
    required  MyPaginatedRequestsData myPaginatedRequestsData,
  }) {
    return _requestsRepository.getAcceptedRequests(myPaginatedRequestsData);
  }
}
