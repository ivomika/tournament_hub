import 'package:flutter/foundation.dart';

/// QR-данные, адрес и вспомогательные подписи для доступа зрителя.
@immutable
sealed class SpectatorAccessScreenState {
  /// Создаёт неизменяемый снимок данных доступа зрителя.
  const factory SpectatorAccessScreenState({
    required String qrPayload,
    required String note,
    required bool noteBelowCode,
    String? scanHint,
    String? address,
  }) = _SpectatorAccessScreenState;

  const SpectatorAccessScreenState._({
    required this.qrPayload,
    required this.note,
    required this.noteBelowCode,
    this.scanHint,
    this.address,
  });

  /// Исходные данные для кодирования QR. Они передаются в кодировщик без форматирования.
  final String qrPayload;

  /// Дополнительная поясняющая строка рядом с основными данными.
  final String note;

  /// Переносит пояснение под QR-код в выбранной композиции.
  final bool noteBelowCode;

  /// Подсказка сканирования, которая скрывается при null.
  final String? scanHint;

  /// Читаемый адрес, который можно открыть или скопировать.
  final String? address;
}

final class _SpectatorAccessScreenState extends SpectatorAccessScreenState {
  const _SpectatorAccessScreenState({
    required super.qrPayload,
    required super.note,
    required super.noteBelowCode,
    super.scanHint,
    super.address,
  }) : super._();
}
