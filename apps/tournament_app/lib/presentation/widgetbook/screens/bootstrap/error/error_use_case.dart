import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/bootstrap/bootstrap_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец после неудачного действия.
final bootstrapErrorUseCase = WidgetbookUseCase(
  name: 'error',
  builder: BootstrapErrorUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана инициализации приложения.
abstract final class BootstrapErrorUseCase {
  /// Создаёт экземпляр экрана инициализации приложения для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(BootstrapErrorUseCase),
    child: BootstrapFixture(phase: BootstrapPhase.error),
  );
}
