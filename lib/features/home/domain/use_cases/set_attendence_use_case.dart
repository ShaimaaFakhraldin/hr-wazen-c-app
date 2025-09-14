import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/home/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/home/home.dart';
import 'package:injectable/injectable.dart';

@injectable
class SetAttendenceUseCase {
  const SetAttendenceUseCase(this._homeRepository);

  final HomeRepository _homeRepository;

  Future<Either<AppExceptions, GeneralApiResponseEntity>> execute({
    required SetAttendenceForm setAttendenceFormData,
  }) {
    return _homeRepository.setAttendence(setAttendenceFormData);
  }
}
