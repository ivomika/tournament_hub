import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/screens/settings/settings_screen.dart';
import 'package:tournament_app/presentation/state/settings/settings_state.dart';

/// Показывает воспроизводимое состояние экрана настроек приложения при заданных входных данных.
class SettingsFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец экрана настроек приложения для визуального сценария.
  const SettingsFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}

  /// Формирует подпись варианта оформления для текущего языка.
  static void appearance(AppearanceChoice value) {}

  /// Формирует подпись варианта языка для отображения в настройках.
  static void language(LanguageChoice value) {}
  @override
  Widget build(BuildContext context) => SettingsScreen(
    state: const SettingsScreenState(
      appearance: AppearanceChoice.dark,
      language: LanguageChoice.russian,
    ),
    onBack: action,
    onAppearanceChanged: appearance,
    onLanguageChanged: language,
  );
}
