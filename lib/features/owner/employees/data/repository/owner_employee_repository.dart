import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';

abstract class OwnerEmployeeRepository {
  Future<Either<AppExceptions, AttendenceRateModel>> getEmployeeAttendenceRate(
      String dateType,
      );

  Future<Either<AppExceptions, OwnerEmployeesEntity>> getEmployees(
      );
  Future<Either<AppExceptions, EmployeeInfoModel>> getEmployeeInfo(
      int id,
      String attendence,
      String task
      );
}
