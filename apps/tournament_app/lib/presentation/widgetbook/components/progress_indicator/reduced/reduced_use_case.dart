import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/progress_indicator/progress_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final progressReducedUseCase = WidgetbookUseCase(
  name: 'reduced',
  builder: ProgressReducedUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние индикатора хода операции.
abstract final class ProgressReducedUseCase {
  /// Создаёт экземпляр индикатора хода операции для предпросмотра.
  static Widget build(BuildContext context) =>
      const ProgressFixture(reduced: true);
}
