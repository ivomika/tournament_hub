import 'package:flutter/widgets.dart';
import 'package:tournament_app/app/composition/lifecycle/app_profile_session.dart';
import 'package:tournament_app/app/navigation/coordination/screen_navigation_callbacks.dart';
import 'package:tournament_app/presentation/screens/profile/profile_screen.dart';
import 'package:tournament_app/presentation/state/profile/mapper/profile_presentation_mapper.dart';
import 'package:tournament_app/presentation/state/profile/profile_state.dart';

/// Связывает изменения сохранённого профиля с экраном просмотра.
class ProfileBinding extends StatelessWidget {
  /// Подключает экран к наблюдаемой сессии профиля и намерениям его маршрута.
  const ProfileBinding({
    required this.profile,
    required this.navigation,
    super.key,
  });

  /// Источник актуального сохранённого имени пользователя.
  final AppProfileSession profile;

  /// Действия перехода для конкретной записи экрана профиля.
  final ScreenNavigationCallbacks navigation;

  @override
  Widget build(BuildContext context) =>
      ListenableBuilder(listenable: profile, builder: _screen);

  Widget _screen(BuildContext context, Widget? child) {
    final current = profile.profile;
    return ProfileScreen(
      state: current == null
          ? const ProfileScreenState(name: '', initials: '')
          : ProfilePresentationMapper.map(current),
      onBack: navigation.back,
      onEdit: navigation.editProfile,
      onCreate: null,
      onRecent: null,
      onSettings: null,
      onAbout: null,
      onContact: null,
    );
  }
}
