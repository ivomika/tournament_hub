import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';

/// Данные для подтверждения выхода участника из турнира.
@immutable
sealed class WithdrawScreenState {
  /// Создаёт неизменяемый снимок данных подтверждения выхода участника.
  const factory WithdrawScreenState({
    required String description,
    required PlayerDisplay player,
    required String title,
  }) = _WithdrawScreenState;

  const WithdrawScreenState._({
    required this.description,
    required this.player,
    required this.title,
  });

  /// Пояснение, которое сопровождает основной заголовок или действие.
  final String description;

  /// Данные для показа имени, персонажа и аватара участника.
  final PlayerDisplay player;

  /// Заголовок, переданный вызывающей стороной для текущего представления.
  final String title;
}

final class _WithdrawScreenState extends WithdrawScreenState {
  const _WithdrawScreenState({
    required super.description,
    required super.player,
    required super.title,
  }) : super._();
}
