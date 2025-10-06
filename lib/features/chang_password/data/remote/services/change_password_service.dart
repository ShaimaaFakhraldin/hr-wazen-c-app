import 'package:dio/dio.dart';
import 'package:hr_wazen/features/chang_password/chang_password.dart';
import 'package:injectable/injectable.dart';
import 'package:retrofit/retrofit.dart';

part 'change_password_service.g.dart';
@RestApi()
@injectable
abstract class ChangePasswordService{
  @factoryMethod
  factory ChangePasswordService(Dio dio) = _ChangePasswordService;

  @POST(ChangePasswordEndPoints.changePasswordEUrl)
  Future<void> setNewPassword(@Body() NewPasswordModel newPassword);
}
