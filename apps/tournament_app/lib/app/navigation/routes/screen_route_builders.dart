import 'package:flutter/widgets.dart';
import 'package:tournament_app/app/navigation/coordination/screen_navigation_callbacks.dart';
import 'package:tournament_app/app/navigation/routes/app_routes.dart';
import 'package:tournament_app/presentation/screens/about/about_screen.dart';
import 'package:tournament_app/presentation/screens/bootstrap/bootstrap_screen.dart';
import 'package:tournament_app/presentation/screens/bracket/bracket_screen.dart';
import 'package:tournament_app/presentation/screens/champion/champion_screen.dart';
import 'package:tournament_app/presentation/screens/contact/contact_screen.dart';
import 'package:tournament_app/presentation/screens/distribution/distribution_screen.dart';
import 'package:tournament_app/presentation/screens/forfeit/forfeit_screen.dart';
import 'package:tournament_app/presentation/screens/guest_add/guest_add_screen.dart';
import 'package:tournament_app/presentation/screens/guest_remove/guest_remove_screen.dart';
import 'package:tournament_app/presentation/screens/history/history_screen.dart';
import 'package:tournament_app/presentation/screens/home/home_screen.dart';
import 'package:tournament_app/presentation/screens/match_result/match_result_screen.dart';
import 'package:tournament_app/presentation/screens/participant_access/participant_access_screen.dart';
import 'package:tournament_app/presentation/screens/profile/profile_screen.dart';
import 'package:tournament_app/presentation/screens/profile_edit/profile_edit_screen.dart';
import 'package:tournament_app/presentation/screens/result_locked/result_locked_screen.dart';
import 'package:tournament_app/presentation/screens/results/results_screen.dart';
import 'package:tournament_app/presentation/screens/roster/roster_screen.dart';
import 'package:tournament_app/presentation/screens/settings/settings_screen.dart';
import 'package:tournament_app/presentation/screens/setup/setup_screen.dart';
import 'package:tournament_app/presentation/screens/spectator_access/spectator_access_screen.dart';
import 'package:tournament_app/presentation/screens/tie/tie_screen.dart';
import 'package:tournament_app/presentation/screens/tournament/tournament_screen.dart';
import 'package:tournament_app/presentation/screens/utility/utility_screen.dart';
import 'package:tournament_app/presentation/screens/withdraw/withdraw_screen.dart';

/// App передаёт состояние экрана; route выбирает типизированный builder.
class ScreenRouteBuilders {
  /// Принимает реализации доступных экранов. У остальных маршрутов используется штатное поведение.
  const ScreenRouteBuilders({
    this.home,
    this.profile,
    this.bootstrap,
    this.tournament,
    this.utility,
    this.profileEdit,
    this.settings,
    this.about,
    this.contact,
    this.history,
    this.setup,
    this.roster,
    this.participantAccess,
    this.guestAdd,
    this.guestRemove,
    this.distribution,
    this.spectatorAccess,
    this.tie,
    this.withdraw,
    this.resultLocked,
    this.bracket,
    this.matchResult,
    this.forfeit,
    this.champion,
    this.results,
  });

  /// Builder главного экрана приложения. При null маршрут использует штатный экран или состояние ошибки.
  final HomeScreen Function(
    BuildContext context,
    HomeRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  home;

  /// Builder просмотра сохранённого профиля. При null маршрут использует штатный экран или состояние ошибки.
  final ProfileScreen Function(
    BuildContext context,
    ProfileRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  profile;

  /// Builder экрана запуска. При null маршрут использует штатный экран или состояние ошибки.
  final BootstrapScreen Function(
    BuildContext context,
    BootstrapRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  bootstrap;

  /// Builder текущих матчей турнира. При null маршрут использует штатный экран или состояние ошибки.
  final TournamentScreen Function(
    BuildContext context,
    TournamentRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  tournament;

  /// Builder дополнительных действий приложения. При null маршрут использует штатный экран или состояние ошибки.
  final UtilityScreen Function(
    BuildContext context,
    UtilityRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  utility;

  /// Builder редактирования имени профиля. При null маршрут использует штатный экран или состояние ошибки.
  final ProfileEditScreen Function(
    BuildContext context,
    ProfileEditRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  profileEdit;

  /// Builder настроек приложения. При null маршрут использует штатный экран или состояние ошибки.
  final SettingsScreen Function(
    BuildContext context,
    SettingsRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  settings;

  /// Builder сведений о приложении. При null маршрут использует штатный экран или состояние ошибки.
  final AboutScreen Function(
    BuildContext context,
    AboutRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  about;

  /// Builder каналов обратной связи. При null маршрут использует штатный экран или состояние ошибки.
  final ContactScreen Function(
    BuildContext context,
    ContactRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  contact;

  /// Builder истории завершённых турниров. При null маршрут использует штатный экран или состояние ошибки.
  final HistoryScreen Function(
    BuildContext context,
    HistoryRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  history;

  /// Builder настройки нового турнира. При null маршрут использует штатный экран или состояние ошибки.
  final SetupScreen Function(
    BuildContext context,
    SetupRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  setup;

  /// Builder состава участников турнира. При null маршрут использует штатный экран или состояние ошибки.
  final RosterScreen Function(
    BuildContext context,
    RosterRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  roster;

  /// Builder подключения участников по коду. При null маршрут использует штатный экран или состояние ошибки.
  final ParticipantAccessScreen Function(
    BuildContext context,
    ParticipantAccessRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  participantAccess;

  /// Builder добавления гостя в турнир. При null маршрут использует штатный экран или состояние ошибки.
  final GuestAddScreen Function(
    BuildContext context,
    GuestAddRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  guestAdd;

  /// Builder удаления гостя из турнира. При null маршрут использует штатный экран или состояние ошибки.
  final GuestRemoveScreen Function(
    BuildContext context,
    GuestRemoveRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  guestRemove;

  /// Builder распределения персонажей. При null маршрут использует штатный экран или состояние ошибки.
  final DistributionScreen Function(
    BuildContext context,
    DistributionRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  distribution;

  /// Builder доступа к просмотру турнира. При null маршрут использует штатный экран или состояние ошибки.
  final SpectatorAccessScreen Function(
    BuildContext context,
    SpectatorAccessRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  spectatorAccess;

  /// Builder разрешения ничьей в турнире. При null маршрут использует штатный экран или состояние ошибки.
  final TieScreen Function(
    BuildContext context,
    TieRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  tie;

  /// Builder снятия участника с турнира. При null маршрут использует штатный экран или состояние ошибки.
  final WithdrawScreen Function(
    BuildContext context,
    WithdrawRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  withdraw;

  /// Builder просмотра зафиксированного результата. При null маршрут использует штатный экран или состояние ошибки.
  final ResultLockedScreen Function(
    BuildContext context,
    ResultLockedRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  resultLocked;

  /// Builder сетки турнира. При null маршрут использует штатный экран или состояние ошибки.
  final BracketScreen Function(
    BuildContext context,
    BracketRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  bracket;

  /// Builder ввода результата матча. При null маршрут использует штатный экран или состояние ошибки.
  final MatchResultScreen Function(
    BuildContext context,
    MatchResultRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  matchResult;

  /// Builder оформления технического поражения. При null маршрут использует штатный экран или состояние ошибки.
  final ForfeitScreen Function(
    BuildContext context,
    ForfeitRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  forfeit;

  /// Builder просмотра победителя турнира. При null маршрут использует штатный экран или состояние ошибки.
  final ChampionScreen Function(
    BuildContext context,
    ChampionRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  champion;

  /// Builder итогов турнира. При null маршрут использует штатный экран или состояние ошибки.
  final ResultsScreen Function(
    BuildContext context,
    ResultsRoute route,
    ScreenNavigationCallbacks navigation,
  )?
  results;
}
