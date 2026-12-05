import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/results/results_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Single Elimination.
final resultsSeUseCase = WidgetbookUseCase(
  name: 'se',
  builder: ResultsSeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана итоговых мест турнира.
abstract final class ResultsSeUseCase {
  /// Создаёт экземпляр экрана итоговых мест турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ResultsSeUseCase),
    child: ResultsFixture(sample: ResultsSample.se),
  );
}
