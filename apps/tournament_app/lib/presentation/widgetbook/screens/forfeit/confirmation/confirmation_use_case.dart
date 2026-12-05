import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/forfeit/forfeit_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с доступным подтверждением действия.
final forfeitConfirmationUseCase = WidgetbookUseCase(
  name: 'confirmation',
  builder: ForfeitConfirmationUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние подтверждения технического поражения.
abstract final class ForfeitConfirmationUseCase {
  /// Создаёт экземпляр подтверждения технического поражения для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ForfeitConfirmationUseCase),
    child: ForfeitFixture(),
  );
}
