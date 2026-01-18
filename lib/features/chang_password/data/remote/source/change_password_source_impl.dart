import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/features/chang_password/chang_password.dart';
import 'package:hr_wazen/features/chang_password/data/models/change_password_form.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ChangePasswordSource)
 class ChangePasswordSourceImpl implements ChangePasswordSource{
ChangePasswordSourceImpl(this._changePasswordService);
final ChangePasswordService _changePasswordService;

 @override
 Future<ApiResponse<dynamic>> setNewPassword(
     NewPasswordModel newPassword,
    ){
   return _changePasswordService.setNewPassword(newPassword);
 }

  @override
  Future<ApiResponse<dynamic>> setOwnerNewPassword(ChangePasswordForm newPassword) {
    return _changePasswordService.setOwnerNewPassword(newPassword);
  }
}
