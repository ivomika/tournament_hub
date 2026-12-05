import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/bootstrap/bootstrap_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final bootstrapDependencyUnavailableUseCase = WidgetbookUseCase(
  name: 'dependency-unavailable',
  builder: BootstrapDependencyUnavailableUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана инициализации приложения.
abstract final class BootstrapDependencyUnavailableUseCase {
  /// Создаёт экземпляр экрана инициализации приложения для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(BootstrapDependencyUnavailableUseCase),
    child: BootstrapFixture(
      phase: BootstrapPhase.error,
      problem: BootstrapProblem.dependencyUnavailable,
    ),
  );
}
