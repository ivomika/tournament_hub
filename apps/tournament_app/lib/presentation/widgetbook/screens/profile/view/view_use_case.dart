import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/profile/profile_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с заполненными данными профиля.
final profileViewUseCase = WidgetbookUseCase(
  name: 'view',
  builder: ProfileViewUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние локального профиля.
abstract final class ProfileViewUseCase {
  /// Создаёт экземпляр локального профиля для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ProfileViewUseCase),
    child: ProfileFixture(newcomer: false),
  );
}
