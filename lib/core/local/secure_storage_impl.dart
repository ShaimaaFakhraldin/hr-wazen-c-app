import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: LocalStorage)
class SecureStorageImpl implements LocalStorage {
  const SecureStorageImpl(this.storage);

  final FlutterSecureStorage storage;

  @override
  Future<String?> get(String key) async => storage.read(key: key);

  @override
  Future<bool> remove(String key) async {
    try {
      await storage.delete(key: key);
      return true;
    } catch (e, stackTrace) {
      logger.e(e.toString(), error: e, stackTrace: stackTrace);
      return false;
    }
  }

  @override
  Future<bool> save(String key, dynamic value) async {
    try {
      await storage.write(key: key, value: value.toString());
      return true;
    } catch (e, stackTrace) {
      logger.e(e.toString(), error: e, stackTrace: stackTrace);
      return false;
    }
  }

  @override
  Future<bool> has(String key) async =>
      Future.value(storage.containsKey(key: key));

  @override
  Future<void> clearCache() async {
    await storage.deleteAll();
  }

  @override
  Future<void> logout() async {

    await storage.delete(key: StorageKeys.token);
    await storage.delete(key: StorageKeys.isLogged);
    await storage.delete(key: StorageKeys.currentUser);
    await storage.delete(key: StorageKeys.userRole);
    await storage.delete(key: StorageKeys.allowToggle);
    await storage.delete(key: StorageKeys.loginType);
    await storage.delete(key: StorageKeys.savedReportFilters);
  }

  @override
  Future<void> unRegisterUser() async {
    await storage.delete(key: StorageKeys.token);
    await storage.delete(key: StorageKeys.isLogged);
    await storage.delete(key: StorageKeys.currentUser);
  }
}
