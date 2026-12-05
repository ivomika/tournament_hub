import 'package:flutter/foundation.dart';
import 'package:tournament_app/presentation/state/profile/view_model/profile_recent_tournament.dart';
import 'package:tournament_app/presentation/state/profile/view_model/profile_statistics.dart';

export 'package:tournament_app/presentation/state/profile/view_model/profile_recent_tournament.dart';
export 'package:tournament_app/presentation/state/profile/view_model/profile_statistics.dart';

/// Имя, аватар и доступные сводки локального профиля.
@immutable
sealed class ProfileScreenState {
  /// Создаёт неизменяемый снимок данных локального профиля.
  const factory ProfileScreenState({
    required String name,
    required String initials,
    ProfileStatistics? statistics,
    ProfileRecentTournament? recent,
  }) = _ProfileScreenState;

  const ProfileScreenState._({
    required this.name,
    required this.initials,
    this.statistics,
    this.recent,
  });

  /// Имя, которое показывается в данном представлении.
  final String name;

  /// Инициалы для аватара, отображаемые при отсутствии изображения.
  final String initials;

  /// Сводка профиля. При null блок статистики скрыт.
  final ProfileStatistics? statistics;

  /// Карточка последнего турнира. При null блок скрыт.
  final ProfileRecentTournament? recent;
}

final class _ProfileScreenState extends ProfileScreenState {
  const _ProfileScreenState({
    required super.name,
    required super.initials,
    super.statistics,
    super.recent,
  }) : super._();
}
