abstract class KeyValueDb {
  // Initializes the key-value database.
  Future<void> init();

  // Get a value from the [KeyValueDb] service, using `key` as its.
  T get<T>(String key, T defaultValue);

  // Put a value to the [KeyValueDb] service, using `key` as its identifier.
  Future<bool> put<T>(String key, {required T value});

  // Romove all [KeyValueDb] service data.
  Future<bool> clear();

  // Remove a value from the [KeyValueDb] service, using `key` as its identifier.
  Future<bool> remove(String key);
}
