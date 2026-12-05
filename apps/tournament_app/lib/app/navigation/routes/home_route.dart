part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес главного экрана приложения.
@TypedGoRoute<HomeRoute>(
  path: '/',
  routes: [
    TypedGoRoute<ProfileRoute>(path: 'profile'),
    TypedGoRoute<RegistrationRoute>(path: 'registration'),
    TypedGoRoute<UtilityRoute>(path: 'utility'),
    TypedGoRoute<ProfileEditRoute>(path: 'profile/edit'),
    TypedGoRoute<SettingsRoute>(path: 'settings'),
    TypedGoRoute<AboutRoute>(path: 'about'),
    TypedGoRoute<ContactRoute>(path: 'contact'),
    TypedGoRoute<HistoryRoute>(path: 'history'),
    TypedGoRoute<SetupRoute>(path: 'setup'),
    TypedGoRoute<TournamentRoute>(path: 'tournament/:tournamentId'),
    TypedGoRoute<RosterRoute>(path: 'tournament/:tournamentId/roster'),
    TypedGoRoute<ParticipantAccessRoute>(
      path: 'tournament/:tournamentId/participant-access',
    ),
    TypedGoRoute<GuestAddRoute>(path: 'tournament/:tournamentId/guest-add'),
    TypedGoRoute<GuestRemoveRoute>(
      path: 'tournament/:tournamentId/guest-remove',
    ),
    TypedGoRoute<DistributionRoute>(
      path: 'tournament/:tournamentId/distribution',
    ),
    TypedGoRoute<SpectatorAccessRoute>(
      path: 'tournament/:tournamentId/spectator-access',
    ),
    TypedGoRoute<TieRoute>(path: 'tournament/:tournamentId/tie'),
    TypedGoRoute<WithdrawRoute>(path: 'tournament/:tournamentId/withdraw'),
    TypedGoRoute<ResultLockedRoute>(
      path: 'tournament/:tournamentId/result-locked',
    ),
    TypedGoRoute<BracketRoute>(path: 'tournament/:tournamentId/bracket'),
    TypedGoRoute<MatchResultRoute>(
      path: 'tournament/:tournamentId/match-result',
    ),
    TypedGoRoute<ForfeitRoute>(path: 'tournament/:tournamentId/forfeit'),
    TypedGoRoute<ChampionRoute>(path: 'tournament/:tournamentId/champion'),
    TypedGoRoute<ResultsRoute>(path: 'tournament/:tournamentId/results'),
  ],
)
class HomeRoute extends AppRoute with $HomeRoute {
  /// Создаёт ссылку для главного экрана приложения.
  const HomeRoute();

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    final controller = session.bind(this, state.pageKey);
    final builder = session.screens.home;
    if (builder != null) return builder(context, this, controller);
    return HomeScreen(
      state: const HomeScreenState(),
      onProfile: controller.openProfile,
      onHistory: null,
      onCreate: null,
      onContinue: null,
    );
  }
}
