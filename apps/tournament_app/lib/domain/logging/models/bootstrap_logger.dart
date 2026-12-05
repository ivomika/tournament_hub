import 'package:tournament_app/domain/logging/models/bootstrap_log_event.dart';
import 'package:tournament_app/domain/logging/ports/logger_port.dart';

/// Принимает только диагностические события запуска приложения.
typedef BootstrapLogger = LoggerPort<BootstrapLogEvent>;
