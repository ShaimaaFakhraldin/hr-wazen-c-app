
import 'package:dio/dio.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';
import 'package:hr_wazen/features/owner/companies/data/remote/endpoints/owner_company_endpoint.dart';
import 'package:hr_wazen/features/owner/employees/data/models/attendence_rate_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/employee_info_model.dart';
import 'package:hr_wazen/features/owner/employees/data/models/owner_employees_entity.dart';
import 'package:hr_wazen/features/owner/employees/data/remote/endpoints/empolyee_data_endpoint.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'owner_company_service.g.dart';

@RestApi()
@injectable
abstract class OwnerCompanyService {
  @factoryMethod
  factory OwnerCompanyService(Dio dio) = _OwnerCompanyService;

  @GET(OwnerCompanyEndpoint.getOwnerCompanies)
  Future<OwnerCompanyModel> getOwnerCompanies();

  @POST(OwnerCompanyEndpoint.switchOwnerCompany)
  Future<GeneralApiResponseEntity> switchCompany(@Query('company_id') int companyId);

}
