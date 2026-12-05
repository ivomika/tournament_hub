import 'dart:async';

import 'package:tournament_app/presentation/navigation/navigation_intent.dart';

/// Связывает действия экрана с типизированными намерениями конкретной записи.
class ScreenNavigationCallbacks {
  /// Принимает получателя, уже привязанного к записи экрана.
  const ScreenNavigationCallbacks(this.navigation);

  /// Получатель, который отклоняет намерения от устаревшей записи.
  final NavigationIntentSink navigation;

  /// Запрашивает открытие профиля из текущей записи.
  void openProfile() {
    unawaited(navigation.submit(const OpenProfileIntent()));
  }

  /// Запрашивает возврат. Способ перехода определяет guard.
  void back() {
    unawaited(navigation.submit(const BackRequestedIntent()));
  }

  /// Запрашивает открытие редактора профиля.
  void editProfile() {
    unawaited(navigation.submit(const OpenProfileEditIntent()));
  }
}
