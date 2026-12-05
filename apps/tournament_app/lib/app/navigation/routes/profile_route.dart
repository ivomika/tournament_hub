part of 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированный адрес просмотра сохранённого профиля.
class ProfileRoute extends AppRoute with $ProfileRoute {
  /// Создаёт ссылку для просмотра сохранённого профиля.
  const ProfileRoute();

  @override
  Future<bool> onExit(BuildContext context, GoRouterState state) =>
      Future.value(_allowExit(context));

  @override
  Widget build(BuildContext context, GoRouterState state) {
    final session = AppNavigationScope.of(context);
    final controller = session.bind(this, state.pageKey);
    final builder = session.screens.profile;
    if (builder != null) return builder(context, this, controller);
    final profile = session.profile;
    if (profile != null) {
      return ProfileBinding(
        key: state.pageKey,
        profile: profile,
        navigation: controller,
      );
    }
    return ProfileScreen(
      state: ProfileScreenState(
        name: session.profile?.profile?.name?.value ?? '',
        initials:
            session.profile?.profile?.name?.value.characters.firstOrNull ?? '',
      ),
      onBack: controller.back,
      onEdit: null,
      onCreate: null,
      onRecent: null,
      onSettings: null,
      onAbout: null,
      onContact: null,
    );
  }
}
