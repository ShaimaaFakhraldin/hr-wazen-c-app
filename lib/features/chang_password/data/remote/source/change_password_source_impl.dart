import 'package:hr_wazen/features/chang_password/chang_password.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: ChangePasswordSource)
 class ChangePasswordSourceImpl implements ChangePasswordSource{
ChangePasswordSourceImpl(this._changePasswordService);
final ChangePasswordService _changePasswordService;

 @override
 Future<void> setNewPassword(
     NewPasswordModel newPassword,
    ){
   return _changePasswordService.setNewPassword(newPassword);
 }
}
