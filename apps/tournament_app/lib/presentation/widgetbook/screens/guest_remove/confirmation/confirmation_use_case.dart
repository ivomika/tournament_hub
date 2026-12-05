import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/guest_remove/guest_remove_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с доступным подтверждением действия.
final guestRemoveConfirmationUseCase = WidgetbookUseCase(
  name: 'confirmation',
  builder: GuestRemoveConfirmationUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние удаления гостя.
abstract final class GuestRemoveConfirmationUseCase {
  /// Создаёт экземпляр удаления гостя для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(GuestRemoveConfirmationUseCase),
    child: GuestRemoveFixture(),
  );
}
