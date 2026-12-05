import 'package:tournament_app/domain/logging/models/log_event.dart';
import 'package:tournament_app/domain/logging/models/log_scope.dart';

/// Действия и исходы, наблюдаемые при изменении имени локального профиля.
enum ProfileLogEvent implements LogEvent {
  /// Запущена проверка ввода до чтения и записи.
  updateStarted,

  /// Начато чтение текущего профиля.
  readStarted,

  /// Хранилище вернуло текущий профиль либо его отсутствие.
  readCompleted,

  /// Начато сохранение нового имени.
  writeStarted,

  /// Сценарий завершился подтверждённой записью или совпадением имён.
  updateSucceeded,

  /// Изменение отклонено из-за ввода или отсутствия профиля.
  updateRejected,

  /// Операция завершилась техническим сбоем.
  updateFailed,

  /// Владелец отменил ожидание результата операции.
  updateCancelled;

  @override
  LogScope get scope => LogScope.profile;
}
