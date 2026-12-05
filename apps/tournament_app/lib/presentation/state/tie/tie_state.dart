import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/design_system/widgets/data_table/app_table_models.dart';

/// Таблица участников с равными очками и состояние пояснения правил.
@immutable
sealed class TieScreenState {
  /// Создаёт неизменяемый снимок данных экрана участников с равными очками.
  factory TieScreenState({
    required String note,
    required bool rulesExpanded,
    required Iterable<AppTableColumn> columns,
    required Iterable<AppTableRow> rows,
  }) = _TieScreenState;

  TieScreenState._({
    required this.note,
    required this.rulesExpanded,
    required Iterable<AppTableColumn> columns,
    required Iterable<AppTableRow> rows,
  }) : columns = List.unmodifiable(columns),
       rows = List.unmodifiable(rows);

  /// Дополнительная поясняющая строка рядом с основными данными.
  final String note;

  /// Указывает, видимо ли дополнительное содержимое секции.
  final bool rulesExpanded;

  /// Данные отображения в порядке, в котором их получит пользователь.
  final List<AppTableColumn> columns;

  /// Данные отображения в порядке, в котором их получит пользователь.
  final List<AppTableRow> rows;
}

final class _TieScreenState extends TieScreenState {
  _TieScreenState({
    required super.note,
    required super.rulesExpanded,
    required super.columns,
    required super.rows,
  }) : super._();
}
