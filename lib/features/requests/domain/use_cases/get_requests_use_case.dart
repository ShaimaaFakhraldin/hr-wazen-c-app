import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/requests/data/models/all_requests.dart';
import 'package:hr_wazen/features/requests/data/repository/requests_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetRequestsUseCase {
  const GetRequestsUseCase(this._requestsRepository);

  final RequestsRepository _requestsRepository;

  Future<Either<AppExceptions, AllRequests>> execute() {
    return _requestsRepository.getRequests();
  }
}
