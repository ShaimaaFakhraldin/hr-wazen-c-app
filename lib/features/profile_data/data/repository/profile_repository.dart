
import 'package:dartz/dartz.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/profile_data/data/model/employee_data_entity.dart';

abstract class ProfileRepository {
  Future<Either<AppExceptions,EmployeeDataEntity>> getProfileData();
}