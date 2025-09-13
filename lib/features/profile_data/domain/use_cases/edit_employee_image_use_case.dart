import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/profile_data/data/repository/profile_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class EditEmployeeImageUseCase {
  const EditEmployeeImageUseCase(this._profileRepository);

  final ProfileRepository _profileRepository;

  Future<Either<AppExceptions, GeneralApiResponseEntity>> execute(File photo) {
    return _profileRepository.updateEmployeeImage(photo);
  }
}