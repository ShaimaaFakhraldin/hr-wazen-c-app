import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/features/login/data/models/login_model.dart';
import 'package:hr_wazen/features/settings/data/models/faq_model.dart';
import 'package:hr_wazen/features/settings/settings.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: SettingsRepository)
class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._settingsSource);

  final SettingsSource _settingsSource;

  @override
  Future<Either<AppExceptions, void>> signOut(String role) async {
    try {
      final response = await _settingsSource.signOut(role);
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, void>> unRegisterPushNotifications(
    String pushNotificationsRequest,
  ) async {
    try {
      final response = await _settingsSource.unRegisterPushNotifications(
        pushNotificationsRequest,
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions(message: e.toString());
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, FaqModel>> getFaqData(String type) async {
    try {
      final response = await _settingsSource.getFaqData(
        type,
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }

  @override
  Future<Either<AppExceptions, LoginModel>> changeUser(
      ChangeUserFormModel form,) async {
    try {
      final response = await _settingsSource.changeUser(
        form,
      );
      return Right(response);
    } catch (e) {
      final exception = AppExceptions.getDioException(e);
      return Left(exception);
    }
  }
}
