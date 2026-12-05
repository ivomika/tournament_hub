import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/withdraw/withdraw_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с доступным подтверждением действия.
final withdrawConfirmationUseCase = WidgetbookUseCase(
  name: 'confirmation',
  builder: WithdrawConfirmationUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние подтверждения выхода участника.
abstract final class WithdrawConfirmationUseCase {
  /// Создаёт экземпляр подтверждения выхода участника для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(WithdrawConfirmationUseCase),
    child: WithdrawFixture(),
  );
}
