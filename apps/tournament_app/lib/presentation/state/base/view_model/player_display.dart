import 'package:flutter/foundation.dart';

/// Плоские данные для отображения участника и назначенного персонажа.
@immutable
class PlayerDisplay {
  /// Создаёт вариант этого представления с заданными значениями.
  const PlayerDisplay({
    required this.character,
    required this.name,
    required this.initials,
  });

  /// Имя персонажа, которое отображается рядом с участником.
  final String character;

  /// Имя, которое показывается в данном представлении.
  final String name;

  /// Инициалы для аватара, отображаемые при отсутствии изображения.
  final String initials;
}
