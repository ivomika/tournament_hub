import 'package:tournament_app/app/navigation/coordination/navigation_entry_id.dart';
import 'package:tournament_app/app/navigation/routes/app_routes.dart';

/// Типизированное действие роутера, разрешённое навигационным guard.
sealed class NavigationEffect {
  /// Инициализирует общий контракт допустимых эффектов.
  const NavigationEffect();
}

/// Открывает экран поверх существующей истории для последующего возврата.
final class PushRouteEffect extends NavigationEffect {
  /// Фиксирует типизированное назначение для добавления в стек.
  const PushRouteEffect(this.route);

  /// Маршрут назначения с параметрами, необходимыми для построения URL.
  final AppRoute route;
}

/// Переходит к другой точке навигации с заменой текущего стека.
final class GoToRouteEffect extends NavigationEffect {
  /// Фиксирует типизированное назначение для замены истории.
  const GoToRouteEffect(this.route);

  /// Маршрут назначения с параметрами, необходимыми для построения URL.
  final AppRoute route;
}

/// Закрывает указанную активную запись и открывает предыдущую.
final class PopRouteEffect extends NavigationEffect {
  /// Закрепляет ожидаемую запись, чтобы эффект не закрыл другой экран.
  const PopRouteEffect(this.entryId);

  /// Запись, которую разрешено удалить.
  final NavigationEntryId entryId;
}
