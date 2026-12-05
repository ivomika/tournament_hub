import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/infrastructure/base/logging/formatters/log_line_formatter.dart';
import 'package:tournament_app/infrastructure/base/logging/contract/log_sink.dart';

/// Печатает безопасные диагностические записи одним сообщением в консоль.
final class PrintLogSinkAdapter implements LogSink {
  /// Использует общий консольный формат, если другой форматтер не передан.
  const PrintLogSinkAdapter({this.formatter = const LogLineFormatter()});

  /// Представляет запись в формате, предназначенном для чтения в консоли.
  final LogLineFormatter formatter;

  @override
  void write(LogRecord record) {
    // Единственный согласованный консольный output adapter проекта.
    // ignore: avoid_print
    print(formatter.format(record));
  }
}
