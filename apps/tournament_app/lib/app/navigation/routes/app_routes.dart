import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:tournament_app/app/composition/bindings/profile_binding.dart';
import 'package:tournament_app/app/composition/bindings/profile_edit_binding.dart';
import 'package:tournament_app/app/composition/bindings/registration_binding.dart';
import 'package:tournament_app/app/navigation/coordination/app_navigation_scope.dart';
import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/presentation/screens/bootstrap/bootstrap_screen.dart';
import 'package:tournament_app/presentation/screens/home/home_screen.dart';
import 'package:tournament_app/presentation/screens/profile/profile_screen.dart';
import 'package:tournament_app/presentation/state/bootstrap/bootstrap_state.dart';
import 'package:tournament_app/presentation/state/home/home_state.dart';
import 'package:tournament_app/presentation/state/profile/profile_state.dart';

part 'app_routes.g.dart';

part 'package:tournament_app/app/navigation/routes/home_route.dart';
part 'package:tournament_app/app/navigation/routes/registration_route.dart';
part 'package:tournament_app/app/navigation/routes/profile_route.dart';
part 'package:tournament_app/app/navigation/routes/bootstrap_route.dart';
part 'package:tournament_app/app/navigation/routes/tournament_route.dart';
part 'package:tournament_app/app/navigation/routes/utility_route.dart';
part 'package:tournament_app/app/navigation/routes/profile_edit_route.dart';
part 'package:tournament_app/app/navigation/routes/settings_route.dart';
part 'package:tournament_app/app/navigation/routes/about_route.dart';
part 'package:tournament_app/app/navigation/routes/contact_route.dart';
part 'package:tournament_app/app/navigation/routes/history_route.dart';
part 'package:tournament_app/app/navigation/routes/setup_route.dart';
part 'package:tournament_app/app/navigation/routes/roster_route.dart';
part 'package:tournament_app/app/navigation/routes/participant_access_route.dart';
part 'package:tournament_app/app/navigation/routes/guest_add_route.dart';
part 'package:tournament_app/app/navigation/routes/guest_remove_route.dart';
part 'package:tournament_app/app/navigation/routes/distribution_route.dart';
part 'package:tournament_app/app/navigation/routes/spectator_access_route.dart';
part 'package:tournament_app/app/navigation/routes/tie_route.dart';
part 'package:tournament_app/app/navigation/routes/withdraw_route.dart';
part 'package:tournament_app/app/navigation/routes/result_locked_route.dart';
part 'package:tournament_app/app/navigation/routes/bracket_route.dart';
part 'package:tournament_app/app/navigation/routes/match_result_route.dart';
part 'package:tournament_app/app/navigation/routes/forfeit_route.dart';
part 'package:tournament_app/app/navigation/routes/champion_route.dart';
part 'package:tournament_app/app/navigation/routes/results_route.dart';

/// Общий контракт типизированных маршрутов приложения и восстановления маршрута из URL.
abstract class AppRoute extends GoRouteData {
  /// Инициализирует общий контракт типизированного назначения.
  const AppRoute();

  @override
  String get location;

  /// Восстанавливает тип и параметры зарегистрированного маршрута. Неизвестный URL даёт FormatException.
  static AppRoute decode(GoRouterState state) {
    final candidates = <AppRoute>[
      const HomeRoute(),
      const ProfileRoute(),
      const BootstrapRoute(),
      const RegistrationRoute(),
      const UtilityRoute(),
      const ProfileEditRoute(),
      const SettingsRoute(),
      const AboutRoute(),
      const ContactRoute(),
      const HistoryRoute(),
      const SetupRoute(),
    ];
    final encodedIdentifier = state.pathParameters['tournamentId'];
    if (encodedIdentifier != null) {
      final identifier = TournamentRoute.decodeId(encodedIdentifier);
      candidates.addAll([
        TournamentRoute(identifier),
        RosterRoute(identifier),
        ParticipantAccessRoute(identifier),
        GuestAddRoute(identifier),
        GuestRemoveRoute(identifier),
        DistributionRoute(identifier),
        SpectatorAccessRoute(identifier),
        TieRoute(identifier),
        WithdrawRoute(identifier),
        ResultLockedRoute(identifier),
        BracketRoute(identifier),
        MatchResultRoute(identifier),
        ForfeitRoute(identifier),
        ChampionRoute(identifier),
        ResultsRoute(identifier),
      ]);
    }
    for (final candidate in candidates) {
      if (Uri.parse(candidate.location).path == state.uri.path) {
        return candidate;
      }
    }
    throw const FormatException('Unknown navigation destination');
  }

  bool _allowExit(BuildContext context) =>
      AppNavigationScope.of(context).allowExit();
}

class _UnboundRouteScreen extends StatelessWidget {
  const _UnboundRouteScreen();

  @override
  Widget build(BuildContext context) => const BootstrapScreen(
    state: BootstrapScreenState(phase: BootstrapPhase.error),
    onRetry: null,
  );
}
