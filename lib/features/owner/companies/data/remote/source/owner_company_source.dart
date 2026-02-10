import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';

abstract class OwnerCompanySource {
  Future<OwnerCompanyModel> getOwnerCompanies();
  Future<GeneralApiResponseEntity> switchCompany(int companyId);

}
