import 'package:tournament_app/domain/base/models/unique_identifier.dart';

/// Выдаёт новые идентификаторы для сценариев приложения.
/// Конкретный алгоритм и источник уникальности определяет адаптер.
abstract interface class IdentifierGeneratorPort {
  /// Возвращает новый идентификатор без привязки к одной доменной сущности.
  UniqueIdentifier generate();
}
