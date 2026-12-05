import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/settings/settings_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final settingsDarkRussianUseCase = WidgetbookUseCase(
  name: 'dark_russian',
  builder: SettingsDarkRussianUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана настроек приложения.
abstract final class SettingsDarkRussianUseCase {
  /// Создаёт экземпляр экрана настроек приложения для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(SettingsDarkRussianUseCase),
    child: SettingsFixture(),
  );
}
