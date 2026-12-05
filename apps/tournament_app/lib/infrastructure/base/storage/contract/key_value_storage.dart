import 'package:tournament_app/domain/domain.dart';

/// Записи локального хранилища, физические ключи которых выбирает адаптер.
enum StorageKey {
  /// Единственная запись локального профиля приложения.
  localProfile,
}

/// Минимальный доступ к строковым значениям локального хранилища.
abstract interface class KeyValueStorage {
  /// Читает значение по ключу. Отсутствующая запись возвращает null.
  /// Технический отказ чтения не подменяется отсутствующей записью.
  OperationRequest<String?> read(StorageKey key);

  /// Заменяет значение по ключу. Завершение подтверждает принятие записи источником.
  /// Отмена ожидания не обещает откат уже принятой хранилищем операции.
  OperationRequest<void> write(StorageKey key, String value);
}
