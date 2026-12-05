import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/registration/registration_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец во время сохранения данных.
final registrationSavingUseCase = WidgetbookUseCase(
  name: 'saving',
  builder: RegistrationSavingUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана регистрации.
abstract final class RegistrationSavingUseCase {
  /// Создаёт экземпляр экрана регистрации для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(RegistrationSavingUseCase),
    child: const RegistrationFixture(
      state: RegistrationScreenState(
        name: 'Иван',
        phase: RegistrationPhase.saving,
      ),
    ),
  );
}
