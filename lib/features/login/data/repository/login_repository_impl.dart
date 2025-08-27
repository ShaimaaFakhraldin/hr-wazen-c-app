

import 'package:dartz/dartz.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/core/local/storage_keys.dart';
import 'package:hr_wazen/features/login/data/models/login_entity.dart';
import 'package:hr_wazen/features/login/data/models/login_form_entity.dart';
import 'package:hr_wazen/features/login/data/remote/source/login_source.dart';
import 'package:hr_wazen/features/login/data/repository/login_reository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: LoginRepository)
class LoginRepositoryImpl implements LoginRepository{
  LoginRepositoryImpl(this._loginSource);
 final LoginSource _loginSource;


 @override
 Future<Either<AppExceptions, LoginEntity>>
 login(LoginFormEntity loginFormEntity) async{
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
 }