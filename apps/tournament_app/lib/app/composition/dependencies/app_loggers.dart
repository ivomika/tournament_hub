import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/infrastructure/base/logging/adapters/print_log_sink_adapter.dart';
import 'package:tournament_app/infrastructure/base/logging/adapters/sink_logger_adapter.dart';
import 'package:tournament_app/infrastructure/base/logging/contract/log_sink.dart';

/// Только app выбирает независимый destination для каждого scope.
final class AppLoggers {
  /// Связывает каждый канал диагностики с собственным получателем. Часы можно подменить для воспроизводимого вывода.
  AppLoggers({
    required LogSink navigationSink,
    required LogSink networkSink,
    LogSink bootstrapSink = const PrintLogSinkAdapter(),
    LogSink profileSink = const PrintLogSinkAdapter(),
    DateTime Function()? clock,
  }) : navigation = SinkLoggerAdapter<NavigationLogEvent>(
         sink: navigationSink,
         clock: clock,
       ),
       network = SinkLoggerAdapter<NetworkLogEvent>(
         sink: networkSink,
         clock: clock,
       ),
       bootstrap = SinkLoggerAdapter<BootstrapLogEvent>(
         sink: bootstrapSink,
         clock: clock,
       ),
       profile = SinkLoggerAdapter<ProfileLogEvent>(
         sink: profileSink,
         clock: clock,
       );

  /// Создаёт набор с консольным выводом для всех каналов.
  factory AppLoggers.console({DateTime Function()? clock}) => AppLoggers(
    navigationSink: const PrintLogSinkAdapter(),
    networkSink: const PrintLogSinkAdapter(),
    clock: clock,
  );

  /// Диагностика решений guard и выполнения переходов.
  final NavigationLogger navigation;

  /// Канал событий сетевых операций с отдельным получателем.
  final NetworkLogger network;

  /// Ход подготовки приложения, повторы и освобождение ресурсов.
  final BootstrapLogger bootstrap;

  /// Диагностика сценариев чтения и изменения профиля.
  final ProfileLogger profile;
}
