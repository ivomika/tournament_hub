part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес дополнительных действий приложения.
class UtilityRoute extends AppRoute with $UtilityRoute {
  /// Создаёт ссылку для дополнительных действий приложения.
  const UtilityRoute();

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    final controller = session.bind(this, state.pageKey);
    final builder = session.screens.utility;
    if (builder != null) return builder(context, this, controller);
    return const _UnboundRouteScreen();
  }
}
