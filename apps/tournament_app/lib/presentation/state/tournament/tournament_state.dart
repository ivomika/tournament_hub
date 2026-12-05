import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';
import 'package:tournament_app/presentation/state/tournament/view_model/tournament_detail.dart';

export 'package:tournament_app/presentation/state/tournament/view_model/tournament_action.dart';
export 'package:tournament_app/presentation/state/tournament/view_model/tournament_detail.dart';
export 'package:tournament_app/presentation/state/tournament/view_model/tournament_detail_content.dart';

/// Текущий матч, следующий состав и дополнительные сведения активного турнира.
@immutable
sealed class TournamentScreenState {
  /// Создаёт неизменяемый снимок данных экрана текущего турнира.
  factory TournamentScreenState({
    required String title,
    required String roundLabel,
    required PlayerDisplay left,
    required PlayerDisplay right,
    required String leftScore,
    required String rightScore,
    required bool hasBracket,
    required Iterable<PlayerDisplay> nextPlayers,
    required Iterable<TournamentDetail> details,
    String? leftPoints,
    String? rightPoints,
  }) = _TournamentScreenState;

  TournamentScreenState._({
    required this.title,
    required this.roundLabel,
    required this.left,
    required this.right,
    required this.leftScore,
    required this.rightScore,
    required this.hasBracket,
    required Iterable<PlayerDisplay> nextPlayers,
    required Iterable<TournamentDetail> details,
    this.leftPoints,
    this.rightPoints,
  }) : nextPlayers = List.unmodifiable(nextPlayers),
       details = List.unmodifiable(details);

  /// Название турнира в заголовке текущей схватки.
  final String title;

  /// Локализованное обозначение раунда текущего матча.
  final String roundLabel;

  /// Готовая подпись счёта участника слева.
  final String leftScore;

  /// Готовая подпись счёта участника справа.
  final String rightScore;

  /// Участник, отображаемый слева в текущей схватке.
  final PlayerDisplay left;

  /// Участник, отображаемый справа в текущей схватке.
  final PlayerDisplay right;

  /// Турнирные очки участника слева. При null подпись скрыта.
  final String? leftPoints;

  /// Турнирные очки участника справа. При null подпись скрыта.
  final String? rightPoints;

  /// Разрешает показывать действие открытия турнирной сетки.
  final bool hasBracket;

  /// Участники следующих запланированных схваток в порядке вывода.
  final List<PlayerDisplay> nextPlayers;

  /// Дополнительные блоки результата или текущего турнира.
  final List<TournamentDetail> details;
}

final class _TournamentScreenState extends TournamentScreenState {
  _TournamentScreenState({
    required super.title,
    required super.roundLabel,
    required super.left,
    required super.right,
    required super.leftScore,
    required super.rightScore,
    required super.hasBracket,
    required super.nextPlayers,
    required super.details,
    super.leftPoints,
    super.rightPoints,
  }) : super._();
}
