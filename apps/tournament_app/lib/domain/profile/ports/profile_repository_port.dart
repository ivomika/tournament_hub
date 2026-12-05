import 'package:tournament_app/domain/base/models/operation_request.dart';
import 'package:tournament_app/domain/profile/entity/local_profile.dart';

/// Чтение и сохранение единственного локального профиля.
/// Запросы возвращают управление отменой вызывающему сценарию.
abstract interface class ProfileRepositoryPort {
  /// Возвращает снимок профиля либо null, если запись отсутствует.
  /// Технический сбой хранилища даёт `ProfileFailureReason.read`, а
  /// повреждённая запись — `ProfileFailureReason.corrupt`.
  OperationRequest<LocalProfile?> read();

  /// Сохраняет снимок профиля. Завершение означает подтверждение адаптером.
  /// Отмена ожидания после начала записи не гарантирует откат.
  OperationRequest<void> save(LocalProfile profile);
}
