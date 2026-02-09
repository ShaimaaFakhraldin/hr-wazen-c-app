import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';


abstract class OwnerCompanyRepository {
  Future<Either<AppExceptions, OwnerCompanyModel>> getOwnerCompanies();
  Future<Either<AppExceptions, GeneralApiResponseEntity>> switchCompany(int companyId);
}
