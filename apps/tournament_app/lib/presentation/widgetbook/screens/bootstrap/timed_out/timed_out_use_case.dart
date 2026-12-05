import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/bootstrap/bootstrap_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец при превышении времени ожидания.
final bootstrapTimedOutUseCase = WidgetbookUseCase(
  name: 'timed-out',
  builder: BootstrapTimedOutUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана инициализации приложения.
abstract final class BootstrapTimedOutUseCase {
  /// Создаёт экземпляр экрана инициализации приложения для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(BootstrapTimedOutUseCase),
    child: BootstrapFixture(
      phase: BootstrapPhase.error,
      problem: BootstrapProblem.timedOut,
    ),
  );
}
