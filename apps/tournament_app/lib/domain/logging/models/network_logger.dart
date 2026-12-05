import 'package:tournament_app/domain/logging/models/network_log_event.dart';
import 'package:tournament_app/domain/logging/ports/logger_port.dart';

/// Принимает только диагностические события сетевых запросов.
typedef NetworkLogger = LoggerPort<NetworkLogEvent>;
