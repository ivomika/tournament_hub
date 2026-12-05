import 'package:flutter/foundation.dart';

/// Показатели профиля, предварительно отформатированные для вывода.
@immutable
class ProfileStatistics {
  /// Создаёт вариант локального профиля с заданными значениями.
  const ProfileStatistics({
    required this.wins,
    required this.tournaments,
    required this.matches,
  });

  /// Итоговый показатель профиля, готовый для вывода.
  final String wins;

  /// Итоговый показатель профиля, готовый для вывода.
  final String tournaments;

  /// Итоговый показатель профиля, готовый для вывода.
  final String matches;
}
