import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/bootstrap/bootstrap_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец при недоступных данных профиля.
final bootstrapProfileUnavailableUseCase = WidgetbookUseCase(
  name: 'profile-unavailable',
  builder: BootstrapProfileUnavailableUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана инициализации приложения.
abstract final class BootstrapProfileUnavailableUseCase {
  /// Создаёт экземпляр экрана инициализации приложения для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(BootstrapProfileUnavailableUseCase),
    child: const BootstrapFixture(
      phase: BootstrapPhase.error,
      problem: BootstrapProblem.profileUnavailable,
    ),
  );
}
