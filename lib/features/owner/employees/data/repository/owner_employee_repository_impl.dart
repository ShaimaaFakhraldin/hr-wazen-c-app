import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';
import 'package:hr_wazen/features/owner/employees/data/remote/source/owner_employee_source.dart';
import 'package:hr_wazen/features/owner/employees/data/repository/owner_employee_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OwnerEmployeeRepository)
class OwnerEmployeeRepositoryImpl implements OwnerEmployeeRepository {
  OwnerEmployeeRepositoryImpl(this._ownerEmployeeSource);

  final OwnerEmployeeSource _ownerEmployeeSource;

  @override
  Future<Either<AppExceptions, AttendenceRateModel>> getEmployeeAttendenceRate(
    String dateType,
  ) async {
    try {
      final response = await _ownerEmployeeSource
          .getOwnerEmployeeAttendenceRate(
            dateType,
          );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, OwnerEmployeesEntity>> getEmployees() async {
    try {final response = await _ownerEmployeeSource.getOwnerEmployees();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, EmployeeInfoModel>> getEmployeeInfo(int id,String attendence,String task) async{
    try {
      final response = await _ownerEmployeeSource.getOwnerEmployeeInfo(id,attendence,task);
    return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }
}
