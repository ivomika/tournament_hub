import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/tournament/tournament_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Double Elimination.
final tournamentDeUseCase = WidgetbookUseCase(
  name: 'de',
  builder: TournamentDeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана текущего турнира.
abstract final class TournamentDeUseCase {
  /// Создаёт экземпляр экрана текущего турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(TournamentDeUseCase),
    child: TournamentFixture(sample: TournamentSample.de),
  );
}
