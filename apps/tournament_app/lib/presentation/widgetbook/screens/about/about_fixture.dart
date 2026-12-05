import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/screens/about/about_screen.dart';
import 'package:tournament_app/presentation/state/about/about_state.dart';

/// Показывает воспроизводимое состояние раздела сведений о приложении при заданных входных данных.
class AboutFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец раздела сведений о приложении для визуального сценария.
  const AboutFixture({required this.expanded, super.key});

  /// Указывает, видимо ли дополнительное содержимое секции.
  final bool expanded;

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => AboutScreen(
    state: AboutScreenState(version: 'Версия · макет', rulesExpanded: expanded),
    onBack: action,
    onToggleRules: action,
  );
}
