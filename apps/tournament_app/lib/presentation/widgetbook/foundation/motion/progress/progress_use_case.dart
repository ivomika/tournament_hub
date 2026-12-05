import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/motion/motion_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final motionProgressUseCase = WidgetbookUseCase(
  name: 'Material3 progress',
  builder: MotionProgressUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние анимаций.
abstract final class MotionProgressUseCase {
  /// Создаёт экземпляр анимаций для предпросмотра.
  static Widget build(BuildContext context) => const MotionProgressFixture();
}
