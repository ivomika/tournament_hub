import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/results/results_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для формата Double Elimination.
final resultsDeUseCase = WidgetbookUseCase(
  name: 'de',
  builder: ResultsDeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана итоговых мест турнира.
abstract final class ResultsDeUseCase {
  /// Создаёт экземпляр экрана итоговых мест турнира для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ResultsDeUseCase),
    child: ResultsFixture(sample: ResultsSample.de),
  );
}
