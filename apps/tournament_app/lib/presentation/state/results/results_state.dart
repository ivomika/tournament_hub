import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/design_system/widgets/ranking_row/app_ranking_row.dart';
import 'package:tournament_app/presentation/state/results/view_model/ranking_entry.dart';
import 'package:tournament_app/presentation/state/results/view_model/ranking_group.dart';
import 'package:tournament_app/presentation/state/results/view_model/results_explanation.dart';

export 'package:tournament_app/presentation/state/results/view_model/ranking_entry.dart';
export 'package:tournament_app/presentation/state/results/view_model/ranking_group.dart';
export 'package:tournament_app/presentation/state/results/view_model/results_explanation.dart';

/// Итоговое расположение участников и связанные действия просмотра.
@immutable
sealed class ResultsScreenState {
  /// Создаёт неизменяемый снимок данных экрана итоговых мест турнира.
  factory ResultsScreenState({
    required String title,
    required String meta,
    required RankingEntry featured,
    required AppRankValuePlacement valuePlacement,
    required bool hasBracket,
    required Iterable<RankingGroup> groups,
    ResultsExplanation? explanation,
  }) = _ResultsScreenState;

  ResultsScreenState._({
    required this.title,
    required this.meta,
    required this.featured,
    required this.valuePlacement,
    required this.hasBracket,
    required Iterable<RankingGroup> groups,
    this.explanation,
  }) : groups = List.unmodifiable(groups);

  /// Заголовок, переданный вызывающей стороной для текущего представления.
  final String title;

  /// Краткие сведения о завершённом турнире под заголовком.
  final String meta;

  /// Элемент, который выделяется относительно остального списка.
  final RankingEntry featured;

  /// Определяет, где располагается значение относительно основной подписи.
  final AppRankValuePlacement valuePlacement;

  /// Разрешает показывать действие открытия турнирной сетки.
  final bool hasBracket;

  /// Группы итоговых мест в порядке отображения.
  final List<RankingGroup> groups;

  /// Примечание, раскрывающее причину итогового распределения мест. При null блок скрыт.
  final ResultsExplanation? explanation;
}

final class _ResultsScreenState extends ResultsScreenState {
  _ResultsScreenState({
    required super.title,
    required super.meta,
    required super.featured,
    required super.valuePlacement,
    required super.hasBracket,
    required super.groups,
    super.explanation,
  }) : super._();
}
