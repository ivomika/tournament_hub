import 'package:tournament_app/app/bootstrap/execution/bootstrap_resource.dart';
import 'package:tournament_app/domain/domain.dart';

/// Разделяет обязательную подготовку и запуск операций после появления UI.
enum BootstrapPlacement {
  /// Зависимость требуется до вызова runApp.
  beforeApplication,

  /// Состояние шага можно показать в уже запущенном UI.
  afterApplication,
}

/// Описывает отменяемый шаг запуска с типизированным входом и ресурсом на выходе.
abstract interface class BootstrapStep<Input, Output> {
  /// Фаза запуска, в которой исполнитель вызывает шаг.
  BootstrapPlacement get placement;

  /// onCancel обязан также уметь очистить незавершённую/неуспешную попытку.
  OperationRequest<BootstrapResource<Output>> start(Input input);
}
