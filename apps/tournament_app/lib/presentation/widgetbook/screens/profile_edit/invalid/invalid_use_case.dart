import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/profile_edit/profile_edit_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец после ошибки проверки ввода.
final profileEditInvalidUseCase = WidgetbookUseCase(
  name: 'invalid',
  builder: ProfileEditInvalidUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние редактирования имени профиля.
abstract final class ProfileEditInvalidUseCase {
  /// Создаёт экземпляр редактирования имени профиля для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ProfileEditInvalidUseCase),
    child: const ProfileEditFixture(
      phase: ProfileEditPhase.invalidName,
      name: '',
    ),
  );
}
