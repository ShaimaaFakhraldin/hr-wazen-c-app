import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';
import 'package:hr_wazen/features/owner/companies/data/repository/owner_company_repository.dart';

import 'package:injectable/injectable.dart';

@injectable
class SwitchCompanyUseCase {
  const SwitchCompanyUseCase(this._ownerCompanyRepository);

  final OwnerCompanyRepository _ownerCompanyRepository;

  Future<Either<AppExceptions, GeneralApiResponseEntity>> execute(
      int companyId
      ) {
    return _ownerCompanyRepository.switchCompany(companyId);
}
}