import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/core/data/models/general_api_response_entity.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/login.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: LoginRepository)
class LoginRepositoryImpl implements LoginRepository{
  LoginRepositoryImpl(this._loginSource);
 final LoginSource _loginSource;


 @override
 Future<Either<AppExceptions, LoginModel>>
 login(LoginFormModel loginFormEntity) async{
   try
   {
     final response = await _loginSource.login(loginFormEntity);
     return Right(response);
   }
   catch(e) {
     final exception = AppExceptions.getDioException(e);
     return Left(exception);
   }
   }


  @override
  Future<Either<AppExceptions, GeneralApiResponseEntity>>
  forgetPassword(ForgetPasswordFormModel formEntity) async{
    try
    {
      final response = await _loginSource.forgetPassword(formEntity);
      return Right(response);
    }
    catch(e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, LoginModel>>
  loginOwner(LoginFormModel loginFormEntity) async{
    try
    {
      final response = await _loginSource.loginOwner(loginFormEntity);
      return Right(response);
    }
    catch(e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, LoginModel>>
  signIn(LoginFormModel loginFormEntity) async{
    try
    {
      final response = await _loginSource.signIn(loginFormEntity);
      return Right(response);
    }
    catch(e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
 }
