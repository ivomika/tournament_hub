import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/bootstrap/bootstrap_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец на шаге подготовки обязательного компонента.
final bootstrapPreparingComponentUseCase = WidgetbookUseCase(
  name: 'preparing-component',
  builder: BootstrapPreparingComponentUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана инициализации приложения.
abstract final class BootstrapPreparingComponentUseCase {
  /// Создаёт экземпляр экрана инициализации приложения для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(BootstrapPreparingComponentUseCase),
    child: BootstrapFixture(
      phase: BootstrapPhase.loading,
      currentStep: BootstrapCurrentStep.component,
    ),
  );
}
