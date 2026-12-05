import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/registration/registration_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец после неудачного действия.
final registrationErrorUseCase = WidgetbookUseCase(
  name: 'error',
  builder: RegistrationErrorUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана регистрации.
abstract final class RegistrationErrorUseCase {
  /// Создаёт экземпляр экрана регистрации для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(RegistrationErrorUseCase),
    child: const RegistrationFixture(
      state: RegistrationScreenState(
        name: 'Иван',
        phase: RegistrationPhase.saveError,
      ),
    ),
  );
}
