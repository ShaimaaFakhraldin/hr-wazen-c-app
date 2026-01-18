import 'dart:io';
import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/profile/data/model/employee_data_entity.dart';
import 'package:hr_wazen/features/profile/data/model/owner_data_info.dart';
import 'package:hr_wazen/features/profile/data/remote/source/profile_source.dart';
import 'package:hr_wazen/features/profile/data/repository/profile_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  ProfileRepositoryImpl(this._profileSource);

  final ProfileSource _profileSource;

  @override
  Future<Either<AppExceptions, EmployeeDataEntity>> getProfileData() async {
    try {
      final response = await _profileSource.getProfileData();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>> updateEmployeeImage(
      File file) async {
    try {
      final response = await _profileSource.updateEmployeeImage(file);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, OwnerDataInfo>> getOwnerProfileData() async{
    try {
      final response = await _profileSource.getOwnerProfileData();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

}
