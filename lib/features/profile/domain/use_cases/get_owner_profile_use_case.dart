import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/profile/data/model/employee_data_entity.dart';
import 'package:hr_wazen/features/profile/data/model/owner_data_info.dart';
import 'package:hr_wazen/features/profile/data/repository/profile_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOwnerProfileUseCase {
  const GetOwnerProfileUseCase(this._profileRepository);

  final ProfileRepository _profileRepository;

  Future<Either<AppExceptions, OwnerDataInfo>> execute() {
    return _profileRepository.getOwnerProfileData();
  }
}
