import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/guest_add/guest_add_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final guestAddNameUseCase = WidgetbookUseCase(
  name: 'name',
  builder: GuestAddNameUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние добавления гостя.
abstract final class GuestAddNameUseCase {
  /// Создаёт экземпляр добавления гостя для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(GuestAddNameUseCase),
    child: GuestAddFixture(),
  );
}
