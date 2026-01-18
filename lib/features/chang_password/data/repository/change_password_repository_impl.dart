import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/chang_password/chang_password.dart';
import 'package:hr_wazen/features/chang_password/data/models/change_password_form.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ChangePasswordRepository)
class ChangePasswordRepositoryImpl implements ChangePasswordRepository{
  ChangePasswordRepositoryImpl(this._passwordSource);
  final ChangePasswordSource _passwordSource;


  @override
  Future<Either<AppExceptions, ApiResponse<dynamic>>>
  setNewPassword(NewPasswordModel newPassword) async{
    try
    {
      final response = await _passwordSource.setNewPassword(newPassword);
      return Right(response);
    }
    catch(e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, ApiResponse<dynamic>>> setOwnerNewPassword(ChangePasswordForm newPassword) async{
    try
    {
      final response = await _passwordSource.setOwnerNewPassword(newPassword);
      return Right(response);
    }
    catch(e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
