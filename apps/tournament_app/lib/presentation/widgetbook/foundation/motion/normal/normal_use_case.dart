import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/motion/motion_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final motionNormalUseCase = WidgetbookUseCase(
  name: 'normal reveal',
  builder: MotionNormalUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние анимаций.
abstract final class MotionNormalUseCase {
  /// Создаёт экземпляр анимаций для предпросмотра.
  static Widget build(BuildContext context) =>
      const MotionFixture(reduced: false);
}
