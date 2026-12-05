import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/base/view_model/player_display.dart';

/// Состав с уже назначенными персонажами в порядке показа.
@immutable
sealed class DistributionScreenState {
  /// Создаёт неизменяемый снимок данных экрана распределения персонажей.
  factory DistributionScreenState({required Iterable<PlayerDisplay> players}) =
      _DistributionScreenState;

  DistributionScreenState._({required Iterable<PlayerDisplay> players})
    : players = List.unmodifiable(players);

  /// Состав участников в порядке отображения на экране.
  final List<PlayerDisplay> players;
}

final class _DistributionScreenState extends DistributionScreenState {
  _DistributionScreenState({required super.players}) : super._();
}
