import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/bootstrap/bootstrap_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец на шаге подготовки профиля.
final bootstrapPreparingProfileUseCase = WidgetbookUseCase(
  name: 'preparing-profile',
  builder: BootstrapPreparingProfileUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана инициализации приложения.
abstract final class BootstrapPreparingProfileUseCase {
  /// Создаёт экземпляр экрана инициализации приложения для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(BootstrapPreparingProfileUseCase),
    child: const BootstrapFixture(
      phase: BootstrapPhase.loading,
      currentStep: BootstrapCurrentStep.profile,
    ),
  );
}
