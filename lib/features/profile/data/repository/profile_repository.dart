import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/profile/data/model/employee_data_entity.dart';
import 'package:hr_wazen/features/profile/data/model/owner_data_info.dart';

abstract class ProfileRepository {
  Future<Either<AppExceptions, EmployeeDataEntity>> getProfileData();

  Future<Either<AppExceptions, GeneralApiResponseEntity>> updateEmployeeImage(
    File file,
  );
  Future<Either<AppExceptions, OwnerDataInfo>> getOwnerProfileData();
}
