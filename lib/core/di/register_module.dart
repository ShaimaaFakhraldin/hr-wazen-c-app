import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:local_auth/local_auth.dart';
import 'package:package_info_plus/package_info_plus.dart';

@module
abstract class RegisterModule {
  @preResolve
  // @lazySingleton
  Future<PackageInfo> get packageInfo => PackageInfo.fromPlatform();

  // @lazySingleton
  DeviceInfoPlugin get deviceInfo => DeviceInfoPlugin();

  FlutterSecureStorage get secureStorage => const FlutterSecureStorage(
        aOptions: AndroidOptions(
          encryptedSharedPreferences: true,
        ),
      );

  LocalAuthentication get localAuthentication => LocalAuthentication();
}
