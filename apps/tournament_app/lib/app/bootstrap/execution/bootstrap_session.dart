import 'dart:async';

import 'package:tournament_app/app/bootstrap/execution/bootstrap_plan_step.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_resources.dart';

/// Владеет результатом успешного запуска и ресурсами, от которых он зависит.
final class BootstrapSession<Value> {
  /// Принимает готовый результат и ресурсы для последующей очистки.
  BootstrapSession(this.value, Iterable<BootstrapPlanStep> resources)
    : _resources = List.unmodifiable(resources);

  /// Готовое значение, которое потребляет приложение до закрытия сессии.
  final Value value;
  final List<BootstrapPlanStep> _resources;
  Future<void>? _closing;

  /// Освобождает удерживаемые ресурсы, повторный вызов ожидает ту же очистку.
  Future<void> close() {
    final closing = _closing;
    if (closing != null) return closing;

    final completion = Completer<void>();
    _closing = completion.future;
    completion.complete(BootstrapResources.close(_resources));
    return completion.future;
  }
}
