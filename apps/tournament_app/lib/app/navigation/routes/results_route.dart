part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес итогов турнира.
class ResultsRoute extends AppRoute with $ResultsRoute {
  /// Создаёт ссылку для итогов турнира, привязанную к указанному турниру.
  const ResultsRoute(
    @TypedQueryParameter(
      encoder: TournamentRoute.encodeId,
      decoder: TournamentRoute.decodeId,
    )
    this.tournamentId,
  );

  /// Идентификатор турнира, который кодируется в сегменте URL.
  final TournamentId tournamentId;

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    final controller = session.bind(this, state.pageKey);
    final builder = session.screens.results;
    if (builder != null) return builder(context, this, controller);
    return const _UnboundRouteScreen();
  }
}
