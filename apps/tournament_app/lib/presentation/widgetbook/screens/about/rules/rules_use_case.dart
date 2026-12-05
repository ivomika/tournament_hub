import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/about/about_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final aboutRulesUseCase = WidgetbookUseCase(
  name: 'rules',
  builder: AboutRulesUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние раздела сведений о приложении.
abstract final class AboutRulesUseCase {
  /// Создаёт экземпляр раздела сведений о приложении для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(AboutRulesUseCase),
    child: AboutFixture(expanded: true),
  );
}
