import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/registration/registration_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с открытым редактированием.
final registrationEditingUseCase = WidgetbookUseCase(
  name: 'editing',
  builder: RegistrationEditingUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана регистрации.
abstract final class RegistrationEditingUseCase {
  /// Создаёт экземпляр экрана регистрации для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(RegistrationEditingUseCase),
    child: const RegistrationFixture(
      state: RegistrationScreenState(
        name: 'Иван',
        phase: RegistrationPhase.editing,
      ),
    ),
  );
}
