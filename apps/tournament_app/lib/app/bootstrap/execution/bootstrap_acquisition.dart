/// Scheduler не извлекает Output по ключу: typed узел сам фиксирует свой lease.
abstract interface class BootstrapAcquisition {
  /// Передаёт полученный ресурс из попытки запуска в контрольную точку плана.
  void commit();

  /// Освобождает ресурс, который попытка не смогла передать плану.
  Future<void> close();
}
