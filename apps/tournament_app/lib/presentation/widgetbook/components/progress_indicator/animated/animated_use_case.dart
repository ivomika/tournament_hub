import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/components/progress_indicator/progress_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final progressAnimatedUseCase = WidgetbookUseCase(
  name: 'animated',
  builder: ProgressAnimatedUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние индикатора хода операции.
abstract final class ProgressAnimatedUseCase {
  /// Создаёт экземпляр индикатора хода операции для предпросмотра.
  static Widget build(BuildContext context) => const ProgressFixture();
}
