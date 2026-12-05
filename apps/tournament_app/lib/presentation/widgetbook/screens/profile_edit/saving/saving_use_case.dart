import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/profile_edit/profile_edit_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец во время сохранения данных.
final profileEditSavingUseCase = WidgetbookUseCase(
  name: 'saving',
  builder: ProfileEditSavingUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние редактирования имени профиля.
abstract final class ProfileEditSavingUseCase {
  /// Создаёт экземпляр редактирования имени профиля для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ProfileEditSavingUseCase),
    child: const ProfileEditFixture(
      phase: ProfileEditPhase.saving,
      name: 'Иван Михайлов',
    ),
  );
}
