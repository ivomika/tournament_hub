import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/registration/registration_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец после ошибки проверки ввода.
final registrationInvalidUseCase = WidgetbookUseCase(
  name: 'invalid',
  builder: RegistrationInvalidUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана регистрации.
abstract final class RegistrationInvalidUseCase {
  /// Создаёт экземпляр экрана регистрации для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(RegistrationInvalidUseCase),
    child: const RegistrationFixture(
      state: RegistrationScreenState(
        name: '',
        phase: RegistrationPhase.invalidName,
      ),
    ),
  );
}
