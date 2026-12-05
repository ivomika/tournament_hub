part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес настройки нового турнира.
class SetupRoute extends AppRoute with $SetupRoute {
  /// Создаёт ссылку для настройки нового турнира.
  const SetupRoute();

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    final controller = session.bind(this, state.pageKey);
    final builder = session.screens.setup;
    if (builder != null) return builder(context, this, controller);
    return const _UnboundRouteScreen();
  }
}
