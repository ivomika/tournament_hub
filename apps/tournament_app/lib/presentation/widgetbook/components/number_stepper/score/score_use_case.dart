import 'package:tournament_app/presentation/widgetbook/components/component_preview.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/components/number_stepper/app_number_stepper.dart';
import 'package:tournament_app/presentation/widgetbook/components/number_stepper/stepper_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final stepperScoreUseCase = WidgetbookUseCase(
  name: 'score',
  builder: StepperScoreUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние пошагового изменения числа.
abstract final class StepperScoreUseCase {
  /// Создаёт экземпляр пошагового изменения числа для предпросмотра.
  static Widget build(BuildContext context) =>
      const ComponentPreview(child: StepperFixture(kind: AppStepperKind.input));
}
