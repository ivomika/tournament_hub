import 'package:tournament_app/app/navigation/coordination/navigation_context.dart';
import 'package:tournament_app/app/navigation/effects/navigation_effect.dart';
import 'package:tournament_app/app/navigation/guards/navigation_decision.dart';
import 'package:tournament_app/app/navigation/routes/app_routes.dart';
import 'package:tournament_app/presentation/navigation/navigation_intent.dart';

/// Проверяет доступность назначения и превращает намерение в типизированное решение.
class NavigationGuard {
  /// Создаёт guard без состояния. Условия передаются снимком навигации.
  const NavigationGuard();

  /// Проверяет прямой вход в назначение с учётом готовности приложения и профиля.
  bool canEnter(AppRoute route, NavigationContext context) {
    if (context.profileEditStatus == NavigationProfileEditStatus.saving) {
      return false;
    }
    if (route is BootstrapRoute) return true;
    if (!context.initialized) return false;
    if (context.profileStatus == NavigationProfileStatus.registrationRequired) {
      return route is RegistrationRoute;
    }
    return route is! RegistrationRoute;
  }

  /// Проверяет намерение относительно переданного экрана и формирует решение для исполнителя.
  NavigationDecision evaluate(
    NavigationIntent intent,
    NavigationContext context,
  ) {
    if (!context.initialized) {
      return const NavigationDenied(NavigationRejection.notInitialized);
    }
    if (context.profileStatus == NavigationProfileStatus.registrationRequired) {
      return const NavigationDenied(NavigationRejection.unavailable);
    }
    if (context.profileEditStatus == NavigationProfileEditStatus.saving) {
      return const NavigationDenied(NavigationRejection.unavailable);
    }
    if (intent is OpenProfileEditIntent &&
        context.currentRoute is ProfileRoute) {
      return NavigationAllowed(
        const PushRouteEffect(ProfileEditRoute()),
        context.entryId,
        context.revision,
      );
    }
    if (intent is ProfileNameSavedIntent &&
        context.currentRoute is ProfileEditRoute &&
        context.profileEditStatus == NavigationProfileEditStatus.saved) {
      return _returnToProfile(context);
    }
    if (intent is ProfileRegisteredIntent &&
        context.currentRoute is RegistrationRoute) {
      return NavigationAllowed(
        const GoToRouteEffect(HomeRoute()),
        context.entryId,
        context.revision,
      );
    }
    if (intent is OpenProfileIntent) {
      if (context.currentRoute is ProfileRoute) {
        return const NavigationDenied(NavigationRejection.alreadyAtDestination);
      }
      if (context.currentRoute is! HomeRoute) {
        return const NavigationDenied(NavigationRejection.unavailable);
      }
      return NavigationAllowed(
        const PushRouteEffect(ProfileRoute()),
        context.entryId,
        context.revision,
      );
    }
    if (intent is OpenTournamentIntent && context.currentRoute is HomeRoute) {
      return NavigationAllowed(
        PushRouteEffect(TournamentRoute(intent.tournamentId)),
        context.entryId,
        context.revision,
      );
    }
    if (intent is BootstrapCompletedIntent &&
        context.currentRoute is BootstrapRoute) {
      return NavigationAllowed(
        const GoToRouteEffect(HomeRoute()),
        context.entryId,
        context.revision,
      );
    }
    if (intent is BackRequestedIntent) {
      if (context.currentRoute is ProfileEditRoute) {
        return _returnToProfile(context);
      }
      if (context.canPop) {
        return NavigationAllowed(
          PopRouteEffect(context.entryId),
          context.entryId,
          context.revision,
        );
      }
      if (context.currentRoute is ProfileRoute ||
          context.currentRoute is TournamentRoute) {
        return NavigationAllowed(
          const GoToRouteEffect(HomeRoute()),
          context.entryId,
          context.revision,
        );
      }
    }
    return const NavigationDenied(NavigationRejection.unavailable);
  }

  NavigationAllowed _returnToProfile(NavigationContext context) {
    if (context.canPop && context.previousRoute is ProfileRoute) {
      return NavigationAllowed(
        PopRouteEffect(context.entryId),
        context.entryId,
        context.revision,
      );
    }
    return NavigationAllowed(
      const GoToRouteEffect(ProfileRoute()),
      context.entryId,
      context.revision,
    );
  }
}
