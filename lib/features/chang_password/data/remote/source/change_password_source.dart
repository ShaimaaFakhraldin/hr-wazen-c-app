
import 'package:hr_wazen/core/data/models/api_response.dart';
import 'package:hr_wazen/features/chang_password/data/models/change_password_form.dart';
import 'package:hr_wazen/features/chang_password/data/models/new_password_model.dart';


abstract class ChangePasswordSource {
  Future<ApiResponse<dynamic>> setNewPassword(
      NewPasswordModel newPassword,
      );
  Future<ApiResponse<dynamic>> setOwnerNewPassword(
      ChangePasswordForm newPassword,
      );
}