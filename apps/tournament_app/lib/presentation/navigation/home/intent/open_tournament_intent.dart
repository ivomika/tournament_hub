part of 'package:tournament_app/presentation/navigation/navigation_intent.dart';

/// Запрашивает открытие выбранного турнира с главного экрана.
final class OpenTournamentIntent extends NavigationIntent {
  /// Фиксирует идентификатор турнира для проверки и выполнения перехода.
  const OpenTournamentIntent(this.tournamentId);

  /// Идентификатор турнира, который выбрал пользователь.
  final TournamentId tournamentId;
}
