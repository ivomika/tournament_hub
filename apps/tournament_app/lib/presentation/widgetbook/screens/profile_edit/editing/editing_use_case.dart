import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/profile_edit/profile_edit_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с открытым редактированием.
final profileEditEditingUseCase = WidgetbookUseCase(
  name: 'editing',
  builder: ProfileEditEditingUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние редактирования имени профиля.
abstract final class ProfileEditEditingUseCase {
  /// Создаёт экземпляр редактирования имени профиля для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ProfileEditEditingUseCase),
    child: ProfileEditFixture(phase: ProfileEditPhase.editing),
  );
}
