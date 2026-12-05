import 'package:flutter/foundation.dart';

/// QR-данные и код сессии для подключения участника.
@immutable
sealed class ParticipantAccessScreenState {
  /// Создаёт неизменяемый снимок данных подключения участника.
  const factory ParticipantAccessScreenState({
    required String qrPayload,
    required String code,
  }) = _ParticipantAccessScreenState;

  const ParticipantAccessScreenState._({
    required this.qrPayload,
    required this.code,
  });

  /// Исходные данные для кодирования QR. Они передаются в кодировщик без форматирования.
  final String qrPayload;

  /// Код сессии, отображаемый рядом с QR-кодом.
  final String code;
}

final class _ParticipantAccessScreenState extends ParticipantAccessScreenState {
  const _ParticipantAccessScreenState({
    required super.qrPayload,
    required super.code,
  }) : super._();
}
