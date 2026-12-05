import 'package:shared_preferences/shared_preferences.dart';
import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/infrastructure/base/storage/contract/key_value_storage.dart';
import 'package:tournament_app/infrastructure/base/storage/exceptions/storage_access_exception.dart';

/// Читает актуальные значения из системного хранилища настроек без локального кеша.
/// Платформа не поддерживает отмену начатого доступа. Запись может завершиться после отмены ожидания.
final class PreferencesKeyValueStorageAdapter implements KeyValueStorage {
  /// Создаёт клиент асинхронного системного хранилища для операций с известными ключами.
  PreferencesKeyValueStorageAdapter() : _preferences = SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;

  @override
  OperationRequest<String?> read(StorageKey key) => OperationRequest(
    result: _access(key, () => _preferences.getString(_encodeKey(key))),
    onCancel: _release,
  );

  @override
  OperationRequest<void> write(StorageKey key, String value) =>
      OperationRequest(
        result: _access(
          key,
          () => _preferences.setString(_encodeKey(key), value),
        ),
        onCancel: _release,
      );

  static Future<Result> _access<Result>(
    StorageKey key,
    Future<Result> Function() action,
  ) async {
    try {
      return await action();
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(StorageAccessException(key, error), stackTrace);
    }
  }

  static String _encodeKey(StorageKey key) => switch (key) {
    StorageKey.localProfile => 'tournament_hub.local_profile',
  };

  // Native API не отменяет уже начатые чтение/запись. Scope завершает ожидание
  // и подавляет позднюю доставку; запись может сохраниться после отмены.
  static Future<void> _release() => Future<void>.value();
}
