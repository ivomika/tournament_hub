import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/profile_edit/profile_edit_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final profileEditNavigationErrorUseCase = WidgetbookUseCase(
  name: 'navigation-error',
  builder: ProfileEditNavigationErrorUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние редактирования имени профиля.
abstract final class ProfileEditNavigationErrorUseCase {
  /// Создаёт экземпляр редактирования имени профиля для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ProfileEditNavigationErrorUseCase),
    child: const ProfileEditFixture(
      phase: ProfileEditPhase.navigationError,
      name: 'Иван Михайлов',
    ),
  );
}
