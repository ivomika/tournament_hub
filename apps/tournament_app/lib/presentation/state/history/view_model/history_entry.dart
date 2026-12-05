import 'package:flutter/foundation.dart';

/// Запись истории с победителем и действием открытия турнира.
@immutable
class HistoryEntry {
  /// Создаёт вариант экрана истории турниров с заданными значениями.
  const HistoryEntry({
    required this.name,
    required this.dateLabel,
    required this.winnerCharacter,
    required this.winnerName,
    required this.initials,
    required this.onOpen,
  });

  /// Имя, которое показывается в данном представлении.
  final String name;

  /// Дата турнира, уже отформатированная для текущего языка.
  final String dateLabel;

  /// Имя персонажа, которое отображается рядом с участником.
  final String winnerCharacter;

  /// Имя участника, завершившего турнир на первом месте.
  final String winnerName;

  /// Инициалы для аватара, отображаемые при отсутствии изображения.
  final String initials;

  /// Запрашивает открытие связанного элемента.
  final VoidCallback? onOpen;
}
