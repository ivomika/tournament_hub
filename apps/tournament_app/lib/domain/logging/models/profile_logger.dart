import 'package:tournament_app/domain/logging/models/profile_log_event.dart';
import 'package:tournament_app/domain/logging/ports/logger_port.dart';

/// Принимает только диагностические события работы с локальным профилем.
typedef ProfileLogger = LoggerPort<ProfileLogEvent>;
