import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';
import 'package:hr_wazen/features/owner/companies/data/remote/services/owner_company_service.dart';
import 'package:hr_wazen/features/owner/companies/data/remote/source/owner_company_source.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: OwnerCompanySource)
class OwnerCompanySourceImpl implements OwnerCompanySource {
  OwnerCompanySourceImpl(this._ownerCompanyService);

  final OwnerCompanyService _ownerCompanyService;

  @override
  Future<OwnerCompanyModel> getOwnerCompanies() {
   return _ownerCompanyService.getOwnerCompanies();
  }

  @override
  Future<GeneralApiResponseEntity> switchCompany(int companyId) {
    return _ownerCompanyService.switchCompany(companyId);
  }



}
