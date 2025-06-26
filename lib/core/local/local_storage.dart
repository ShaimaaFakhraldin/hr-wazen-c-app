abstract class LocalStorage {
  Future<String?> get(String key);

  Future<bool> save(String key, dynamic value);

  Future<bool> remove(String key);

  Future<bool> has(String key);

  Future<void> clearCache();

  Future<void> logout();

  Future<void> unRegisterUser();
}
