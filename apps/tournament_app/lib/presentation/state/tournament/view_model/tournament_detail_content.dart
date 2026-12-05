import 'package:tournament_app/presentation/design_system/widgets/data_table/app_table_models.dart';
import 'package:tournament_app/presentation/state/tournament/view_model/tournament_action.dart';

/// Закрытый список видов содержимого блока турнира.
sealed class TournamentDetailContent {
  /// Создаёт вариант экрана текущего турнира с заданными значениями.
  const TournamentDetailContent();
}

/// Текст для информационного блока турнира.
class TournamentTextContent extends TournamentDetailContent {
  /// Создаёт вариант экрана текущего турнира с заданными значениями.
  const TournamentTextContent(this.text);

  /// Текст для вывода в данном элементе.
  final String text;
}

/// Табличное представление дополнительных данных турнира.
class TournamentTableContent extends TournamentDetailContent {
  /// Создаёт вариант экрана текущего турнира с заданными значениями.
  TournamentTableContent({
    required this.caption,
    required Iterable<AppTableColumn> columns,
    required Iterable<AppTableRow> rows,
  }) : columns = List.unmodifiable(columns),
       rows = List.unmodifiable(rows);

  /// Заголовок таблицы в раскрытом блоке сведений.
  final String caption;

  /// Данные отображения в порядке, в котором их получит пользователь.
  final List<AppTableColumn> columns;

  /// Данные отображения в порядке, в котором их получит пользователь.
  final List<AppTableRow> rows;
}

/// Упорядоченный набор действий для блока турнира.
class TournamentActionsContent extends TournamentDetailContent {
  /// Создаёт вариант экрана текущего турнира с заданными значениями.
  TournamentActionsContent(Iterable<TournamentAction> actions)
    : actions = List.unmodifiable(actions);

  /// Действия в порядке обхода и показа в блоке сведений.
  final List<TournamentAction> actions;
}
