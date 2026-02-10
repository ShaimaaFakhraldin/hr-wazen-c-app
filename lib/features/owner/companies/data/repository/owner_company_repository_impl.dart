import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/owner/companies/data/models/owner_company_model.dart';
import 'package:hr_wazen/features/owner/companies/data/remote/source/owner_company_source.dart';
import 'package:hr_wazen/features/owner/companies/data/repository/owner_company_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OwnerCompanyRepository)
class OwnerCompanyRepositoryImpl implements OwnerCompanyRepository {
  OwnerCompanyRepositoryImpl(this._ownerCompanyource);

  final OwnerCompanySource _ownerCompanyource;

  @override
  Future<Either<AppExceptions, OwnerCompanyModel>> getOwnerCompanies()async {
    try {
      final response = await _ownerCompanyource.getOwnerCompanies();
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>> switchCompany(int companyId)async {
    try {
      final response = await _ownerCompanyource.switchCompany(companyId);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

}
