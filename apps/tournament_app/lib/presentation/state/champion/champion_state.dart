import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';

/// Данные чемпиона для представления победы.
@immutable
sealed class ChampionScreenState {
  /// Создаёт неизменяемый снимок данных экрана чемпиона.
  const factory ChampionScreenState({
    required String title,
    required PlayerDisplay winner,
  }) = _ChampionScreenState;

  const ChampionScreenState._({required this.title, required this.winner});

  /// Заголовок, переданный вызывающей стороной для текущего представления.
  final String title;

  /// Данные для показа имени, персонажа и аватара участника.
  final PlayerDisplay winner;
}

final class _ChampionScreenState extends ChampionScreenState {
  const _ChampionScreenState({required super.title, required super.winner})
    : super._();
}
