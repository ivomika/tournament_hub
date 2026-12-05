import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/bootstrap/bootstrap_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец пока обязательная операция выполняется.
final bootstrapLoadingUseCase = WidgetbookUseCase(
  name: 'loading',
  builder: BootstrapLoadingUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана инициализации приложения.
abstract final class BootstrapLoadingUseCase {
  /// Создаёт экземпляр экрана инициализации приложения для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(BootstrapLoadingUseCase),
    child: BootstrapFixture(phase: BootstrapPhase.loading),
  );
}
