/// Команды запуска, допустимость которых зависит от текущей фазы.
enum BootstrapCommand {
  /// Выполняет обязательную подготовку до вызова runApp.
  beforeApp,

  /// Продолжает план после появления первого экрана.
  afterApp,

  /// Повторяет отказавший шаг после старта UI.
  retry,
}

/// Сигнализирует о попытке запустить команду в недопустимой фазе.
final class BootstrapPhaseException implements Exception {
  /// Фиксирует команду, которую исполнитель отклонил.
  const BootstrapPhaseException(this.command);

  /// Отклонённая команда запуска.
  final BootstrapCommand command;
}
