import 'package:tournament_app/domain/logging/models/log_scope.dart';

/// Типизированное диагностическое событие с закреплённой областью.
abstract interface class LogEvent {
  /// Область, определяемая самим событием и используемая для выбора получателя.
  LogScope get scope;
}
