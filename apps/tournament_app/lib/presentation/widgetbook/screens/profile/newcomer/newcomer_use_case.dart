import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/profile/profile_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец для участника без турнирной истории.
final profileNewcomerUseCase = WidgetbookUseCase(
  name: 'newcomer',
  builder: ProfileNewcomerUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние локального профиля.
abstract final class ProfileNewcomerUseCase {
  /// Создаёт экземпляр локального профиля для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ProfileNewcomerUseCase),
    child: ProfileFixture(newcomer: true),
  );
}
