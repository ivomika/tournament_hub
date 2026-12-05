import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:tournament_app/app/navigation/coordination/navigation_context.dart';
import 'package:tournament_app/app/navigation/effects/navigation_effect.dart';
import 'package:tournament_app/app/navigation/effects/navigation_effect_executor.dart';
import 'package:tournament_app/app/navigation/effects/navigation_execution_result.dart';

/// Применяет разрешённые эффекты к роутеру и защищает активную запись при возврате.
class GoRouterEffectExecutor implements NavigationEffectExecutor {
  /// Принимает роутер и функцию получения фактического контекста перехода.
  GoRouterEffectExecutor(this.router, this.readContext);

  /// Экземпляр роутера сессии, которую обслуживает исполнитель.
  final GoRouter router;

  /// Поставщик актуальной записи для проверки перед применением эффекта.
  final NavigationContext Function() readContext;

  /// Эффект, который сейчас исполняется. Null означает отсутствие перехода.
  NavigationEffect? activeEffect;

  @override
  Future<NavigationExecutionResult> execute(NavigationEffect effect) async {
    activeEffect = effect;
    try {
      switch (effect) {
        case PushRouteEffect():
          // push completion belongs to route dismissal, not transition execution.
          unawaited(router.push<void>(effect.route.location));
        case GoToRouteEffect():
          router.go(effect.route.location);
        case PopRouteEffect():
          if (readContext().entryId != effect.entryId || !router.canPop()) {
            return const NavigationExecutionFailed(
              NavigationExecutionFailure.routerUnavailable,
            );
          }
          router.pop();
      }
      WidgetsBinding.instance.ensureVisualUpdate();
      await WidgetsBinding.instance.endOfFrame;
      return const NavigationExecutionSucceeded();
    } on Exception {
      return const NavigationExecutionFailed(
        NavigationExecutionFailure.routerUnavailable,
      );
    } finally {
      activeEffect = null;
    }
  }
}
