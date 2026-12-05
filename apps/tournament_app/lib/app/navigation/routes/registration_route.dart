part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес регистрации локального профиля.
class RegistrationRoute extends AppRoute with $RegistrationRoute {
  /// Создаёт ссылку для регистрации локального профиля.
  const RegistrationRoute();

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    session.bind(this, state.pageKey);
    final profile = session.profile;
    if (profile == null) {
      return const BootstrapScreen(
        state: BootstrapScreenState(phase: BootstrapPhase.error),
        onRetry: null,
      );
    }
    return RegistrationBinding(
      key: state.pageKey,
      profile: profile,
      navigation: session.coordinator.bindToCurrentEntry(),
    );
  }
}
