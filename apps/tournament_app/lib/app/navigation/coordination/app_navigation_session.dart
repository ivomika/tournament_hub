import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:tournament_app/app/composition/dependencies/app_loggers.dart';
import 'package:tournament_app/app/composition/lifecycle/app_profile_session.dart';
import 'package:tournament_app/app/navigation/coordination/navigation_context.dart';
import 'package:tournament_app/app/navigation/coordination/navigation_coordinator.dart';
import 'package:tournament_app/app/navigation/coordination/navigation_entry_id.dart';
import 'package:tournament_app/app/navigation/coordination/screen_navigation_callbacks.dart';
import 'package:tournament_app/app/navigation/effects/go_router_effect_executor.dart';
import 'package:tournament_app/app/navigation/effects/navigation_effect.dart';
import 'package:tournament_app/app/navigation/guards/navigation_decision.dart';
import 'package:tournament_app/app/navigation/guards/navigation_guard.dart';
import 'package:tournament_app/app/navigation/routes/app_routes.dart';
import 'package:tournament_app/app/navigation/routes/screen_route_builders.dart';
import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/presentation/controller/profile_edit/profile_edit_controller.dart';
import 'package:tournament_app/presentation/navigation/navigation_intent.dart';
import 'package:tournament_app/presentation/screens/bootstrap/bootstrap_screen.dart';
import 'package:tournament_app/presentation/state/bootstrap/bootstrap_state.dart';
import 'package:tournament_app/presentation/state/profile_edit/profile_edit_state.dart';

/// Владеет экземпляром роутера и связывает запись экрана с правилами навигации.
class AppNavigationSession {
  /// Настраивает роутер с типизированной начальной точкой входа и зависимостями маршрутов.
  AppNavigationSession({
    AppRoute initialRoute = const HomeRoute(),
    this.initialized = true,
    this.screens = const ScreenRouteBuilders(),
    NavigationLogger? logger,
    this.profile,
  }) : _currentRoute = initialRoute {
    router = GoRouter(
      routes: $appRoutes,
      initialLocation: initialRoute.location,
      onEnter: _onEnter,
      errorBuilder: _navigationError,
    );
    _executor = GoRouterEffectExecutor(router, readContext);
    coordinator = NavigationCoordinator(
      guard: const NavigationGuard(),
      readContext: readContext,
      executor: _executor,
      logger: logger ?? AppLoggers.console().navigation,
    );
    router.routerDelegate.addListener(_routerChanged);
  }

  /// Показывает guard, доступна ли основная навигация после запуска.
  final bool initialized;

  /// Подстановки реальных экранов для зарегистрированных маршрутов.
  final ScreenRouteBuilders screens;

  /// Текущая сессия профиля. Null допустим при запуске без чтения профиля.
  final AppProfileSession? profile;

  /// Роутер этой сессии для подключения корневого приложения.
  late final GoRouter router;

  /// Очередь, в которой проходят намерения всех активных записей сессии.
  late final NavigationCoordinator coordinator;
  late final GoRouterEffectExecutor _executor;
  AppRoute _currentRoute;
  NavigationEntryId _currentEntry = const NavigationEntryId(1);
  int _nextEntry = 1;
  int _revision = 1;
  final _entries = <ValueKey<String>, NavigationEntryId>{};
  final _routes = <ValueKey<String>, AppRoute>{};
  final _controllers = <ValueKey<String>, ScreenNavigationCallbacks>{};
  ProfileEditController? _editor;

  /// Типизированный маршрут активной записи стека.
  AppRoute get currentRoute => _currentRoute;

  Widget _navigationError(BuildContext context, GoRouterState state) =>
      const BootstrapScreen(
        state: BootstrapScreenState(phase: BootstrapPhase.error),
        onRetry: null,
      );

  OnEnterResult _onEnter(
    BuildContext context,
    GoRouterState current,
    GoRouterState next,
    GoRouter router,
  ) {
    try {
      final route = AppRoute.decode(next);
      final snapshot = NavigationContext(
        currentRoute: _currentRoute,
        entryId: _currentEntry,
        revision: _revision,
        initialized: initialized,
        canPop: false,
        profileStatus: _profileStatus,
        profileEditStatus: _editStatus,
      );
      if (!const NavigationGuard().canEnter(route, snapshot)) {
        return const Block.stop();
      }
      return const Allow();
    } on FormatException {
      return const Block.stop();
    } on ArgumentError {
      return const Block.stop();
    }
  }

  /// Проверяет выход из активного маршрута, при необходимости запрашивая переход, разрешённый guard.
  bool allowExit() {
    final effect = _executor.activeEffect;
    if (effect is PopRouteEffect) return effect.entryId == _currentEntry;
    if (effect is GoToRouteEffect) return true;
    if (coordinator.hasPendingRequests) return false;
    final decision = const NavigationGuard().evaluate(
      const BackRequestedIntent(),
      readContext(),
    );
    if (decision is NavigationAllowed &&
        decision.effect is GoToRouteEffect &&
        _currentRoute is ProfileEditRoute) {
      unawaited(
        coordinator.bindToCurrentEntry().submit(const BackRequestedIntent()),
      );
      return false;
    }
    return decision is NavigationAllowed;
  }

  /// Закрепляет callback экрана за записью роутера. Повторная сборка сохраняет привязку.
  ScreenNavigationCallbacks bind(AppRoute route, ValueKey<String> key) {
    _routes[key] = route;
    _entries.putIfAbsent(key, _allocateEntry);
    _routerChanged();
    return _controllers.putIfAbsent(
      key,
      () => ScreenNavigationCallbacks(coordinator.bindToEntry(_entries[key]!)),
    );
  }

  NavigationEntryId _allocateEntry() => NavigationEntryId(++_nextEntry);

  void _routerChanged() {
    final matches = router.routerDelegate.currentConfiguration.matches;
    if (matches.isEmpty) return;
    final activeKeys = matches.map((match) => match.pageKey).toSet();
    _entries.removeWhere((key, entry) => !activeKeys.contains(key));
    _routes.removeWhere((key, route) => !activeKeys.contains(key));
    _controllers.removeWhere((key, controller) => !activeKeys.contains(key));
    final key = matches.last.pageKey;
    final route = _routes[key];
    final entry = _entries[key];
    if (route == null || entry == null || entry == _currentEntry) return;
    _currentRoute = route;
    _currentEntry = entry;
    _revision++;
  }

  /// Возвращает снимок стека и фаз профиля, используемый для оценки перехода.
  NavigationContext readContext() => NavigationContext(
    currentRoute: _currentRoute,
    entryId: _currentEntry,
    revision: _revision,
    initialized: initialized,
    canPop: router.canPop(),
    profileStatus: _profileStatus,
    profileEditStatus: _editStatus,
    previousRoute: _previousRoute,
  );

  AppRoute? get _previousRoute {
    final matches = router.routerDelegate.currentConfiguration.matches;
    if (matches.length < 2) return null;
    return _routes[matches[matches.length - 2].pageKey];
  }

  NavigationProfileEditStatus get _editStatus => switch (_editor?.state.phase) {
    ProfileEditPhase.saving => NavigationProfileEditStatus.saving,
    ProfileEditPhase.completed => NavigationProfileEditStatus.saved,
    _ => NavigationProfileEditStatus.idle,
  };

  /// Подключает фазу редактора к guard до закрытия этой записи.
  void attachEditor(ProfileEditController controller) => _editor = controller;

  /// Отсоединяет указанный редактор, сохраняя текущий, если его уже заменили.
  void detachEditor(ProfileEditController controller) {
    if (identical(_editor, controller)) _editor = null;
  }

  NavigationProfileStatus get _profileStatus {
    final session = profile;
    if (session != null && session.profile?.isComplete != true) {
      return NavigationProfileStatus.registrationRequired;
    }
    return NavigationProfileStatus.ready;
  }

  /// Отключает обработку запросов, снимает подписки и освобождает роутер.
  void dispose() {
    coordinator.dispose();
    router.routerDelegate.removeListener(_routerChanged);
    router.dispose();
  }
}
