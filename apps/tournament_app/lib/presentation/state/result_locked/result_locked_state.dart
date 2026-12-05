import 'package:flutter/foundation.dart';

/// Данные матча, результат которого нельзя редактировать, и причина блокировки.
@immutable
sealed class ResultLockedScreenState {
  /// Создаёт неизменяемый снимок данных экрана заблокированного результата.
  const factory ResultLockedScreenState({
    required String title,
    required String matchLabel,
    required String pairingLabel,
    required String reason,
  }) = _ResultLockedScreenState;

  const ResultLockedScreenState._({
    required this.title,
    required this.matchLabel,
    required this.pairingLabel,
    required this.reason,
  });

  /// Заголовок, переданный вызывающей стороной для текущего представления.
  final String title;

  /// Обозначение заблокированной схватки в сетке турнира.
  final String matchLabel;

  /// Пара участников заблокированной схватки.
  final String pairingLabel;

  /// Готовое объяснение причины, по которой исправление результата недоступно.
  final String reason;
}

final class _ResultLockedScreenState extends ResultLockedScreenState {
  const _ResultLockedScreenState({
    required super.title,
    required super.matchLabel,
    required super.pairingLabel,
    required super.reason,
  }) : super._();
}
