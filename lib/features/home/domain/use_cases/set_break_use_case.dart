import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/home/data/repository/home_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class SetBreakUseCase {
  const SetBreakUseCase(this._homeRepository);

  final HomeRepository _homeRepository;

  Future<Either<AppExceptions, GeneralApiResponseEntity>> execute({
    required SetAttendenceForm setAttendenceFormData,
  }) {
    return _homeRepository.setBreak(setAttendenceFormData);
  }
}