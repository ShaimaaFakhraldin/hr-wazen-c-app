import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/repository/owner_employee_repository.dart';
import 'package:hr_wazen/features/reports_details/data/model/financial_details.dart';
import 'package:hr_wazen/features/reports_details/data/repository/report_details_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetEmployeeInfoUseCase {
  const GetEmployeeInfoUseCase(this._ownerEmployeeRepository);

  final OwnerEmployeeRepository _ownerEmployeeRepository;

  Future<Either<AppExceptions, EmployeeInfoModel>> execute(
      int id,
      String attendence,
      String task
      ) {
    return _ownerEmployeeRepository.getEmployeeInfo(id,attendence,task);
  }
}