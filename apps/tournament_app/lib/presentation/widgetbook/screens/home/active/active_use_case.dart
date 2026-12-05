import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/home/home_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с активным турниром.
final homeActiveUseCase = WidgetbookUseCase(
  name: 'active',
  builder: HomeActiveUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние главного экрана.
abstract final class HomeActiveUseCase {
  /// Создаёт экземпляр главного экрана для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(HomeActiveUseCase),
    child: HomeFixture(active: true),
  );
}
