import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';
import 'package:hr_wazen/features/owner/companies/data/repository/owner_company_repository.dart';

import 'package:injectable/injectable.dart';

@injectable
class GetOwnerCompanyUseCase {
  const GetOwnerCompanyUseCase(this._ownerCompanyRepository);

  final OwnerCompanyRepository _ownerCompanyRepository;

  Future<Either<AppExceptions, OwnerCompanyModel>> execute(
      ) {
    return _ownerCompanyRepository.getOwnerCompanies();
  }
}