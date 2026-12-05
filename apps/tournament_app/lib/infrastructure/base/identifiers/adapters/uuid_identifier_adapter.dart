import 'package:uuid/uuid.dart';
import 'package:tournament_app/domain/domain.dart';

/// Генерирует UUID версии 4 для идентификаторов приложения.
final class UuidIdentifierAdapter implements IdentifierGeneratorPort {
  /// Создаёт адаптер со штатным источником случайности библиотеки UUID.
  UuidIdentifierAdapter() : _uuid = const Uuid();

  final Uuid _uuid;

  @override
  UniqueIdentifier generate() => UniqueIdentifier(_uuid.v4());
}
