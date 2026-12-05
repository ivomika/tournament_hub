import 'package:tournament_app/domain/domain.dart';

/// Оформляет структурированные записи для чтения в консоли.
final class LogLineFormatter {
  /// Создаёт форматтер без состояния и внешних зависимостей.
  const LogLineFormatter();

  static const _border = '────────────────────────────────────────────────────';

  /// Формирует блок с временем UTC, областью, уровнем и доступными подробностями.
  String format(LogRecord record) {
    final output = StringBuffer()
      ..writeln('┌─ [${record.scope.name}] [${record.level.name}] $_border');
    _section(output, 'Время UTC', record.timestamp.toUtc().toIso8601String());
    _section(output, 'Событие', record.event.toString());
    final message = record.message;
    if (message != null && message.isNotEmpty) {
      output.writeln('├$_border');
      _section(output, 'Подробности', message);
    }
    final error = record.error;
    if (error != null) {
      output.writeln('├$_border');
      _section(output, 'Ошибка', error.toString());
    }
    final stackTrace = record.stackTrace;
    if (stackTrace != null) _section(output, 'Стек', stackTrace.toString());
    output.write('└$_border');
    return output.toString();
  }

  void _section(StringBuffer output, String label, String value) {
    output.writeln('│ $label:');
    for (final line in value.split('\n')) {
      output.writeln('│   ${line.replaceAll('\r', '')}');
    }
  }
}
