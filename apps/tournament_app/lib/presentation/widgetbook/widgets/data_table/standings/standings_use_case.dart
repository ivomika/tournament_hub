import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/data_table/table_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final tableStandingsUseCase = WidgetbookUseCase(
  name: 'Standings',
  builder: TableStandingsUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние таблицы данных.
abstract final class TableStandingsUseCase {
  /// Создаёт экземпляр таблицы данных для предпросмотра.
  static Widget build(BuildContext context) => const TableFixture();
}
