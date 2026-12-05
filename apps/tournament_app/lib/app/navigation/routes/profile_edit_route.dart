part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес редактирования имени профиля.
class ProfileEditRoute extends AppRoute with $ProfileEditRoute {
  /// Создаёт ссылку для редактирования имени профиля.
  const ProfileEditRoute();

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    final controller = session.bind(this, state.pageKey);
    final builder = session.screens.profileEdit;
    if (builder != null) return builder(context, this, controller);
    final profile = session.profile;
    if (profile != null) {
      return ProfileEditBinding(
        key: state.pageKey,
        profile: profile,
        navigation: session,
        onBack: controller.back,
      );
    }
    return const _UnboundRouteScreen();
  }
}
