import 'package:hr_wazen/core/exceptions/app_exceptions.dart';
import 'package:hr_wazen/core/local/local_storage.dart';
import 'package:hr_wazen/core/local/storage_keys.dart';
import 'package:hr_wazen/features/login/data/local/services/biometric/biometric_storage.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_android/local_auth_android.dart';
import 'package:local_auth_darwin/types/auth_messages_ios.dart';

@LazySingleton(as: BiometricStorage)
class BiometricStorageImpl implements BiometricStorage {
  const BiometricStorageImpl(this.localStorage, this.localAuthentication);

  final LocalStorage localStorage;
  final LocalAuthentication localAuthentication;

  @override
  Future<bool> isEnabledBiometrics() async {
    final value = await localStorage.get(StorageKeys.biometricEnabled);
    return value == null || value == 'true';
  }

  @override
  Future<bool> canUseBiometrics() async {
    return await localAuthentication.canCheckBiometrics ||
        await localAuthentication.isDeviceSupported();
  }

  @override
  Future<Either<AppExceptions, bool>> authenticate({
    required String cancelTitle,
    required String title,
    required String useYourBiometricCredentials,
  }) async {
    try {
      final result = await localAuthentication.authenticate(
        authMessages: [
          IOSAuthMessages(
            cancelButton: cancelTitle,
            localizedFallbackTitle: title,
          ),
          AndroidAuthMessages(signInTitle: title, cancelButton: cancelTitle),
        ],
        localizedReason: useYourBiometricCredentials,
      );
      return Right(result);
    } on PlatformException catch (exception) {
      return Left(AppExceptions(message: '$exception'));
    } catch (exception) {
      return Left(AppExceptions(message: '$exception'));
    }
  }

  @override
  Future<bool> get() async {
    final value = await localStorage.get(StorageKeys.biometricEnabled);
    return value == null || value == 'true';
  }

  @override
  Future<void> remove() async {
    await localStorage.remove(StorageKeys.biometricEnabled);
    await localStorage.remove(StorageKeys.biometricGuid);
  }

  @override
  Future<bool> save(bool value) async {
    final isSaved = await localStorage.save(
      StorageKeys.biometricEnabled,
      value.toString(),
    );
    return isSaved;
  }
}
