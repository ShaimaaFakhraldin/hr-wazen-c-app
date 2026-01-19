
import 'package:dio/dio.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';
import 'package:hr_wazen/features/owner/employees/data/remote/endpoints/empolyee_data_endpoint.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'owner_employee_service.g.dart';

@RestApi()
@injectable
abstract class OwnerEmployeeService {
  @factoryMethod
  factory OwnerEmployeeService(Dio dio) = _OwnerEmployeeService;

  @GET(OwnerEmpolyeeDataEndpoint.getEmployeeAttendenceRate)
  Future<AttendenceRateModel> getOwnerEmployeeAttendenceRate(
      @Query('date_type') String dateType,
      );


  @GET(OwnerEmpolyeeDataEndpoint.getOwnerEmployees)
  Future<OwnerEmployeesEntity> getOwnerEmployees();

  @GET(OwnerEmpolyeeDataEndpoint.getOwnerEmployeesInfo)
  Future<EmployeeInfoModel> getOwnerEmployeeInfo(
      @Query('id') int id,
  @Query('attendance_date_type') String attendence,
  @Query('task_date_type') String task

      );

}
