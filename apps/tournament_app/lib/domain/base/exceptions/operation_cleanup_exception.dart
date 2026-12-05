/// Сбои очистки активных источников, собранные после запроса их отмены.
final class OperationCleanupException implements Exception {
  /// Фиксирует неизменяемый снимок ошибок всех неудачных очисток.
  OperationCleanupException(Iterable<Object> errors)
    : errors = List.unmodifiable(errors);

  /// Ошибки отмены отдельных источников, собранные после попытки очистить каждый из них.
  final List<Object> errors;
}
