import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/contact/contact_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final contactUnavailableUseCase = WidgetbookUseCase(
  name: 'unavailable',
  builder: ContactUnavailableUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана связи с разработчиками.
abstract final class ContactUnavailableUseCase {
  /// Создаёт экземпляр экрана связи с разработчиками для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ContactUnavailableUseCase),
    child: ContactFixture(),
  );
}
