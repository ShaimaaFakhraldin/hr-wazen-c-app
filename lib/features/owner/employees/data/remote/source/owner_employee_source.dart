import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';

abstract class OwnerEmployeeSource {
  Future<AttendenceRateModel> getOwnerEmployeeAttendenceRate(String dateType);
  Future<OwnerEmployeesEntity> getOwnerEmployees();
  Future<EmployeeInfoModel> getOwnerEmployeeInfo(int id,String attendence,String task);

}
