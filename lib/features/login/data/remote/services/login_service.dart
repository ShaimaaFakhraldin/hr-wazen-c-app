import 'package:dio/dio.dart';
import 'package:hr_wazen/features/login/data/models/login_entity.dart';
import 'package:hr_wazen/features/login/data/models/login_form_entity.dart';
import 'package:hr_wazen/features/login/data/remote/endPoints/login_endpoints.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';
part 'login_service.g.dart';
@RestApi()
@injectable
abstract class LoginService{
  @factoryMethod
  factory LoginService(Dio dio) = _LoginService;

  @POST(LoginEndPoints.loginUrl)
  Future<LoginEntity> login(@Body() LoginFormEntity loginFormEntity);
}
