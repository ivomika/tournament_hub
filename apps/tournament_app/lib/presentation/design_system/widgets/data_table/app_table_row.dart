import 'package:tournament_app/presentation/design_system/widgets/data_table/app_table_cell.dart';

/// Набор ячеек одной строки таблицы.
class AppTableRow {
  /// Сохраняет неизменяемый снимок ячеек в порядке столбцов таблицы.
  AppTableRow(Iterable<AppTableCell> cells) : cells = List.unmodifiable(cells);

  /// Значения строки в том же порядке, в котором заданы столбцы.
  final List<AppTableCell> cells;
}
