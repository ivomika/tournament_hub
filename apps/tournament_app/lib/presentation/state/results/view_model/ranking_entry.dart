import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';

/// Строка результата с участником и подписью его итогового значения.
@immutable
class RankingEntry {
  /// Создаёт вариант экрана итоговых мест турнира с заданными значениями.
  const RankingEntry({required this.player, required this.value});

  /// Данные для показа имени, персонажа и аватара участника.
  final PlayerDisplay player;

  /// Значение, которое сравнивает или выводит компонент.
  final String value;
}
