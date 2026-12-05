import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/history/view_model/history_entry.dart';

export 'package:tournament_app/presentation/state/history/view_model/history_entry.dart';

/// Список завершённых турниров и выделенная запись за выбранный период.
@immutable
sealed class HistoryScreenState {
  /// Создаёт неизменяемый снимок данных экрана истории турниров.
  factory HistoryScreenState({
    required String periodLabel,
    HistoryEntry? featured,
    required Iterable<HistoryEntry> entries,
  }) = _HistoryScreenState;

  HistoryScreenState._({
    required this.periodLabel,
    this.featured,
    required Iterable<HistoryEntry> entries,
  }) : entries = List.unmodifiable(entries);

  /// Подпись периода, за который показаны записи.
  final String periodLabel;

  /// Элемент, который выделяется относительно остального списка.
  final HistoryEntry? featured;

  /// Данные отображения в порядке, в котором их получит пользователь.
  final List<HistoryEntry> entries;
}

final class _HistoryScreenState extends HistoryScreenState {
  _HistoryScreenState({
    required super.periodLabel,
    super.featured,
    required super.entries,
  }) : super._();
}
