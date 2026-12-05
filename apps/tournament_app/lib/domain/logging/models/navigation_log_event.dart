import 'package:tournament_app/domain/logging/models/log_event.dart';
import 'package:tournament_app/domain/logging/models/log_scope.dart';

/// Диагностические события принятия и выполнения навигационных намерений.
enum NavigationLogEvent implements LogEvent {
  /// Координатор получил навигационное намерение.
  requested,

  /// Для намерения начато выполнение навигационной операции.
  started,

  /// Навигационный переход принят и выполнен.
  accepted,

  /// Правила перехода отклонили намерение.
  rejected,

  /// Намерение пришло из уже неактуального состояния навигации.
  stale,

  /// Текущая навигационная операция конфликтует с новым намерением.
  conflict,

  /// Запущенный переход отменён.
  cancelled,

  /// Переход завершился техническим сбоем.
  failed,

  /// Совпадающее намерение присоединено к уже запущенной операции.
  coalesced;

  @override
  LogScope get scope => LogScope.navigation;
}
