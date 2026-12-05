import 'package:tournament_app/app/navigation/effects/navigation_effect.dart';
import 'package:tournament_app/app/navigation/effects/navigation_execution_result.dart';

/// Граница, за которой разрешённый эффект преобразуется в действие роутера.
abstract interface class NavigationEffectExecutor {
  /// Выполняет переданный эффект и возвращает типизированный исход применения.
  Future<NavigationExecutionResult> execute(NavigationEffect effect);
}
