import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/tournament/tournament_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец при равенстве очков.
final tournamentTiebreakUseCase = WidgetbookUseCase(
  name: 'tiebreak',
  builder: TournamentTiebreakUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана текущего турнира.
abstract final class TournamentTiebreakUseCase {
  /// Создаёт экземпляр экрана текущего турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(TournamentTiebreakUseCase),
    child: TournamentFixture(sample: TournamentSample.tiebreak),
  );
}
