import 'package:tournament_app/infrastructure/base/storage/contract/key_value_storage.dart';

/// Технический сбой доступа к значению в локальном хранилище.
final class StorageAccessException implements Exception {
  /// Сохраняет типизированный ключ и исходную ошибку для диагностики.
  const StorageAccessException(this.key, this.cause);

  /// Ключ записи, с которой не удалось выполнить операцию.
  final StorageKey key;

  /// Ошибка источника. Может содержать сведения, которые нельзя показывать пользователю.
  final Object cause;
}
