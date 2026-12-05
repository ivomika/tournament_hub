import 'package:tournament_app/domain/logging/models/navigation_log_event.dart';
import 'package:tournament_app/domain/logging/ports/logger_port.dart';

/// Принимает только диагностические события обработки навигационных намерений.
typedef NavigationLogger = LoggerPort<NavigationLogEvent>;
