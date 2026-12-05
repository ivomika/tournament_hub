import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/tournament/tournament_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Single Elimination.
final tournamentSeUseCase = WidgetbookUseCase(
  name: 'se',
  builder: TournamentSeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана текущего турнира.
abstract final class TournamentSeUseCase {
  /// Создаёт экземпляр экрана текущего турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(TournamentSeUseCase),
    child: TournamentFixture(sample: TournamentSample.se),
  );
}
