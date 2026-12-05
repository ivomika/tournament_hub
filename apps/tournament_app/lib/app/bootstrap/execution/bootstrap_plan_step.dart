import 'package:tournament_app/app/bootstrap/execution/bootstrap_acquisition.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_step.dart';
import 'package:tournament_app/domain/domain.dart';

/// Контракт узла для планировщика. Содержит метаданные выполнения без раскрытия типов входа и выхода.
abstract interface class BootstrapPlanStep {
  /// Конкретный тип исходного шага для прогресса и диагностики.
  Type get stepType;

  /// Фаза, в которой разрешено выполнение шага.
  BootstrapPlacement get placement;

  /// Шаг уже передал ресурс в контрольную точку плана.
  bool get isComplete;

  /// Ресурс контрольной точки пригоден для повторного использования.
  bool get isValid;

  /// Привязывает выполнение шага к единственному владельцу плана.
  void claim(Object owner);

  /// Начинает получение ресурса; попытка отдельно решает, сохранить его или освободить.
  OperationRequest<BootstrapAcquisition> start();

  /// Освобождает ресурс сохранённой контрольной точки.
  Future<void> release();
}
