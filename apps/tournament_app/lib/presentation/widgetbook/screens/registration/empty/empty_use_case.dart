import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/registration/registration_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец без записей или введённых данных.
final registrationEmptyUseCase = WidgetbookUseCase(
  name: 'empty',
  builder: RegistrationEmptyUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана регистрации.
abstract final class RegistrationEmptyUseCase {
  /// Создаёт экземпляр экрана регистрации для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(RegistrationEmptyUseCase),
    child: const RegistrationFixture(
      state: RegistrationScreenState(
        name: '',
        phase: RegistrationPhase.editing,
      ),
    ),
  );
}
