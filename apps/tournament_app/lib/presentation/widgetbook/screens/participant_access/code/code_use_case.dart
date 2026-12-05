import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/participant_access/participant_access_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final participantAccessCodeUseCase = WidgetbookUseCase(
  name: 'code',
  builder: ParticipantAccessCodeUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние подключения участника.
abstract final class ParticipantAccessCodeUseCase {
  /// Создаёт экземпляр подключения участника для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ParticipantAccessCodeUseCase),
    child: ParticipantAccessFixture(),
  );
}
