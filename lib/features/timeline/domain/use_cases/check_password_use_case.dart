import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/timeline/data/models/check_password_request.dart';
import 'package:hr_wazen/features/attendance/data/models/set_attendence_form.dart';
import 'package:hr_wazen/features/attendance/data/repository/attendance_repository.dart';
import 'package:hr_wazen/features/timeline/data/repository/timeline_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckPasswordUseCase {
  const CheckPasswordUseCase(this._repository);

  final TimelineRepository _repository;

  Future<Either<AppExceptions, GeneralApiResponseEntity>> execute({
    required  CheckPasswordRequest checkPasswordRequest,

  }) {
    return _repository.checkPassword(checkPasswordRequest);
  }
}
