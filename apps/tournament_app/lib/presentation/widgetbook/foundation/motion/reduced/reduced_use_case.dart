import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/motion/motion_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final motionReducedUseCase = WidgetbookUseCase(
  name: 'reduced reveal',
  builder: MotionReducedUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние анимаций.
abstract final class MotionReducedUseCase {
  /// Создаёт экземпляр анимаций для предпросмотра.
  static Widget build(BuildContext context) =>
      const MotionFixture(reduced: true);
}
