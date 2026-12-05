import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/bracket/bracket_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Double Elimination.
final bracketDeUseCase = WidgetbookUseCase(
  name: 'de',
  builder: BracketDeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана турнирной сетки.
abstract final class BracketDeUseCase {
  /// Создаёт экземпляр экрана турнирной сетки для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(BracketDeUseCase),
    child: BracketFixture(
      sample: BracketSample.de,
      key: const ValueKey(BracketSample.de),
    ),
  );
}
