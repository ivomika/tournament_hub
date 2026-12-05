part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес каналов обратной связи.
class ContactRoute extends AppRoute with $ContactRoute {
  /// Создаёт ссылку для каналов обратной связи.
  const ContactRoute();

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    final controller = session.bind(this, state.pageKey);
    final builder = session.screens.contact;
    if (builder != null) return builder(context, this, controller);
    return const _UnboundRouteScreen();
  }
}
