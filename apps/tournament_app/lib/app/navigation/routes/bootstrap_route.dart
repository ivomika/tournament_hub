part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес экрана запуска.
@TypedGoRoute<BootstrapRoute>(path: '/bootstrap')
class BootstrapRoute extends AppRoute with $BootstrapRoute {
  /// Создаёт ссылку для экрана запуска.
  const BootstrapRoute();

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    final controller = session.bind(this, state.pageKey);
    final builder = session.screens.bootstrap;
    if (builder != null) return builder(context, this, controller);
    return const BootstrapScreen(
      state: BootstrapScreenState(phase: BootstrapPhase.loading),
      onRetry: null,
    );
  }
}
