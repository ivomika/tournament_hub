import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/bracket/bracket_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Single Elimination.
final bracketSeUseCase = WidgetbookUseCase(
  name: 'se',
  builder: BracketSeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана турнирной сетки.
abstract final class BracketSeUseCase {
  /// Создаёт экземпляр экрана турнирной сетки для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(BracketSeUseCase),
    child: BracketFixture(
      sample: BracketSample.se,
      key: const ValueKey(BracketSample.se),
    ),
  );
}
