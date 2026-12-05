import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/results/view_model/ranking_entry.dart';

/// Поддерживаемые варианты экрана итоговых мест турнира и их визуальное назначение.
enum RankingGroupLayout {
  /// Один участник на строку в данной группе.
  single,

  /// Два участника располагаются рядом в пределах итоговой группы.
  paired,
}

/// Неизменяемая группа участников, отображаемая по единой раскладке.
@immutable
class RankingGroup {
  /// Создаёт вариант экрана итоговых мест турнира с заданными значениями.
  RankingGroup({required this.layout, required Iterable<RankingEntry> entries})
    : entries = List.unmodifiable(entries);

  /// Способ размещения элементов в группе.
  final RankingGroupLayout layout;

  /// Данные отображения в порядке, в котором их получит пользователь.
  final List<RankingEntry> entries;
}
