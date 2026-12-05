import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/home/home_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец без записей или введённых данных.
final homeEmptyUseCase = WidgetbookUseCase(
  name: 'empty',
  builder: HomeEmptyUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние главного экрана.
abstract final class HomeEmptyUseCase {
  /// Создаёт экземпляр главного экрана для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(HomeEmptyUseCase),
    child: HomeFixture(active: false),
  );
}
