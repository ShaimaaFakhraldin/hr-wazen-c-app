
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';
import 'package:hr_wazen/features/owner/employees/data/remote/services/owner_employee_service.dart';
import 'package:hr_wazen/features/owner/employees/data/remote/source/owner_employee_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OwnerEmployeeSource)
class OwnerEmployeeSourceImpl implements OwnerEmployeeSource {
  OwnerEmployeeSourceImpl(this._ownerEmployeeService);

  final OwnerEmployeeService _ownerEmployeeService;


  @override
  Future<AttendenceRateModel> getOwnerEmployeeAttendenceRate(String dateType) {
    return _ownerEmployeeService.getOwnerEmployeeAttendenceRate(dateType);
  }

  @override
  Future<OwnerEmployeesEntity> getOwnerEmployees() {
    return _ownerEmployeeService.getOwnerEmployees();
  }

  @override
  Future<EmployeeInfoModel> getOwnerEmployeeInfo(int id,String attendence,String task) {
 return _ownerEmployeeService.getOwnerEmployeeInfo(id,attendence,task);
  }
}
