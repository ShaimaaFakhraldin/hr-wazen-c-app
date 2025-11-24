import 'package:fpdart/fpdart.dart';
import 'package:hr_wazen/core/exceptions/app_exceptions.dart';

abstract class BiometricStorage {
  Future<bool> isEnabledBiometrics();

  Future<bool> canUseBiometrics();

  Future<Either<AppExceptions, bool>> authenticate({
    required String cancelTitle,
    required String title,
    required String useYourBiometricCredentials,
  });

  Future<bool> get();

  Future<bool> save(bool value);

  Future<void> remove();
}
