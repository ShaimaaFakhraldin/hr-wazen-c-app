import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/features/vacation_loan_request/vacation_loan_request.dart';

import 'package:injectable/injectable.dart';

@injectable
class GetAttendanceVacationUseCase {
  const GetAttendanceVacationUseCase(this._requestRepository);

  final RequestRepository _requestRepository;

  Future<Either<AppExceptions, VacationAndAttendanceModel>>
  execute() {
    return _requestRepository.getAttendanceVacationData();
  }
}
