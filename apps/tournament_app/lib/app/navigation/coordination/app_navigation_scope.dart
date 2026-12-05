import 'package:flutter/widgets.dart';
import 'package:tournament_app/app/navigation/coordination/app_navigation_session.dart';

/// Предоставляет маршрутам одну навигационную сессию в пределах дерева приложения.
class AppNavigationScope extends InheritedWidget {
  /// Публикует переданную сессию для потомков этого дерева.
  const AppNavigationScope({
    required this.session,
    required super.child,
    super.key,
  });

  /// Навигационная сессия, общая для маршрутов в этой области.
  final AppNavigationSession session;

  /// Находит ближайшую сессию и подписывает контекст маршрута на её замену.
  static AppNavigationSession of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppNavigationScope>()!.session;

  @override
  bool updateShouldNotify(AppNavigationScope oldWidget) =>
      oldWidget.session != session;
}
