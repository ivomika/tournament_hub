import 'package:flutter/foundation.dart';

/// Строка гостя и доступное для неё действие удаления.
@immutable
class RosterGuest {
  /// Создаёт вариант экрана состава турнира с заданными значениями.
  const RosterGuest({
    required this.name,
    required this.initials,
    required this.onRemove,
  });

  /// Имя, которое показывается в данном представлении.
  final String name;

  /// Инициалы для аватара, отображаемые при отсутствии изображения.
  final String initials;

  /// Запрашивает удаление строки. При null удаление недоступно.
  final VoidCallback? onRemove;
}
