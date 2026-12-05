import 'package:tournament_app/domain/base/models/operation_request.dart';
import 'package:tournament_app/domain/profile/entity/local_profile.dart';
import 'package:tournament_app/domain/profile/ports/profile_repository_port.dart';

/// Читает локальный профиль для выбора следующего шага при запуске приложения.
final class LoadProfileUseCase {
  /// Получает порт, через который будет прочитан сохранённый профиль.
  const LoadProfileUseCase(this.repository);

  /// Источник сохранённого снимка профиля и типизированных отказов чтения.
  final ProfileRepositoryPort repository;

  /// Возвращает отменяемое чтение. Отсутствующий профиль представлен значением null.
  OperationRequest<LocalProfile?> start() => repository.read();
}
