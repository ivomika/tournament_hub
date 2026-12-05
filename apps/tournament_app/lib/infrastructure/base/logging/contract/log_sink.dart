import 'package:tournament_app/domain/domain.dart';

/// Получатель типизированных записей, отделённый от механизмов вывода.
abstract interface class LogSink {
  /// Синхронно принимает запись для вывода. Сбой приёма передаётся исключением.
  /// Если получатель использует очередь, он владеет её отправкой и завершением.
  void write(LogRecord record);
}
