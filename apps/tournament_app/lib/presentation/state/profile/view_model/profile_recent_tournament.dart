import 'package:flutter/foundation.dart';

/// Итог последнего турнира с датой и занятым местом.
@immutable
class ProfileRecentTournament {
  /// Создаёт вариант локального профиля с заданными значениями.
  const ProfileRecentTournament({
    required this.place,
    required this.name,
    required this.character,
    required this.initials,
    required this.date,
  });

  /// Отформатированное итоговое место участника.
  final String place;

  /// Имя, которое показывается в данном представлении.
  final String name;

  /// Имя персонажа, которое отображается рядом с участником.
  final String character;

  /// Инициалы для аватара, отображаемые при отсутствии изображения.
  final String initials;

  /// Дата турнира, уже отформатированная для текущего языка.
  final String date;
}
