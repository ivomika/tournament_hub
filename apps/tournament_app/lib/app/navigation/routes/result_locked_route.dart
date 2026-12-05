part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес просмотра зафиксированного результата.
class ResultLockedRoute extends AppRoute with $ResultLockedRoute {
  /// Создаёт ссылку для просмотра зафиксированного результата, привязанную к указанному турниру.
  const ResultLockedRoute(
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
    final builder = session.screens.resultLocked;
    if (builder != null) return builder(context, this, controller);
    return const _UnboundRouteScreen();
  }
}
