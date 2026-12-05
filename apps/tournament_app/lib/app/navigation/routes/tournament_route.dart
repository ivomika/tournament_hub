part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес текущих матчей турнира.
class TournamentRoute extends AppRoute with $TournamentRoute {
  /// Создаёт ссылку для текущих матчей турнира, привязанную к указанному турниру.
  const TournamentRoute(
    @TypedQueryParameter(
      encoder: TournamentRoute.encodeId,
      decoder: TournamentRoute.decodeId,
    )
    this.tournamentId,
  );

  /// Идентификатор турнира, который кодируется в сегменте URL.
  final TournamentId tournamentId;

  /// Возвращает строковое представление идентификатора для построения адреса маршрута.
  static String encodeId(TournamentId id) => id.value;

  /// Преобразует декодированный сегмент адреса в идентификатор турнира.
  static TournamentId decodeId(String value) => TournamentId(value);

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    final controller = session.bind(this, state.pageKey);
    final builder = session.screens.tournament;
    if (builder != null) return builder(context, this, controller);
    return const _UnboundRouteScreen();
  }
}
