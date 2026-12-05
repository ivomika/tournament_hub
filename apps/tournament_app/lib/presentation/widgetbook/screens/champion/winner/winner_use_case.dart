import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/champion/champion_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец после определения победителя.
final championWinnerUseCase = WidgetbookUseCase(
  name: 'winner',
  builder: ChampionWinnerUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана чемпиона.
abstract final class ChampionWinnerUseCase {
  /// Создаёт экземпляр экрана чемпиона для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ChampionWinnerUseCase),
    child: ChampionFixture(),
  );
}
