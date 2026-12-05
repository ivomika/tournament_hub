import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/roster/view_model/roster_guest.dart';

export 'package:tournament_app/presentation/state/roster/view_model/roster_guest.dart';

/// Состав турнира в порядке показа и общая подпись состава.
@immutable
sealed class RosterScreenState {
  /// Создаёт неизменяемый снимок данных экрана состава турнира.
  factory RosterScreenState({
    required String contextLabel,
    required Iterable<RosterGuest> guests,
  }) = _RosterScreenState;

  RosterScreenState._({
    required this.contextLabel,
    required Iterable<RosterGuest> guests,
  }) : guests = List.unmodifiable(guests);

  /// Локализованная сводка о текущем составе турнира.
  final String contextLabel;

  /// Состав участников в порядке отображения на экране.
  final List<RosterGuest> guests;
}

final class _RosterScreenState extends RosterScreenState {
  _RosterScreenState({required super.contextLabel, required super.guests})
    : super._();
}
