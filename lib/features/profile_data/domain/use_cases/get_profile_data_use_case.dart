import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/profile_data/data/model/employee_data_entity.dart';
import 'package:hr_wazen/features/profile_data/data/repository/profile_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetProfileDataUseCase {
  const GetProfileDataUseCase(this._profileRepository);

  final ProfileRepository _profileRepository;

  Future<Either<AppExceptions, EmployeeDataEntity>> execute() {
    return _profileRepository.getProfileData();
  }
}