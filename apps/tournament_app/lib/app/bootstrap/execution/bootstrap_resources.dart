import 'package:tournament_app/app/bootstrap/execution/bootstrap_plan_step.dart';
import 'package:tournament_app/domain/domain.dart';

/// Освобождает контрольные точки плана и собирает ошибки очистки.
abstract final class BootstrapResources {
  /// Освобождает шаги в обратном порядке и сообщает об ошибках после всех попыток.
  static Future<void> close(Iterable<BootstrapPlanStep> resources) async {
    final errors = <Object>[];
    for (final resource in resources.toList().reversed) {
      try {
        await resource.release();
      } catch (error) {
        collect(errors, error);
      }
    }
    if (errors.isNotEmpty) throw OperationCleanupException(errors);
  }

  /// Добавляет ошибку очистки, разворачивая вложенную группу ошибок.
  static void collect(List<Object> errors, Object error) {
    if (error is OperationCleanupException) {
      errors.addAll(error.errors);
    } else {
      errors.add(error);
    }
  }
}
