import 'package:tournament_app/domain/base/models/operation_request.dart';
import 'package:tournament_app/domain/base/models/operation_sequence.dart';
import 'package:tournament_app/domain/base/ports/identifier_generator_port.dart';
import 'package:tournament_app/domain/profile/entity/local_profile.dart';
import 'package:tournament_app/domain/profile/models/profile_id.dart';
import 'package:tournament_app/domain/profile/models/profile_name.dart';
import 'package:tournament_app/domain/profile/ports/profile_repository_port.dart';

/// Заполняет отсутствующий или незавершённый локальный профиль при регистрации.
final class RegisterProfileUseCase {
  /// Получает хранилище профиля и источник идентификатора для первого сохранения.
  const RegisterProfileUseCase({
    required this.repository,
    required this.identifiers,
  });

  /// Хранилище, которое предоставляет текущий профиль и подтверждает запись.
  final ProfileRepositoryPort repository;

  /// Источник ID для случая, когда сохранённый профиль ещё отсутствует.
  final IdentifierGeneratorPort identifiers;

  /// Проверяет имя и возвращает отменяемый сценарий регистрации.
  /// Сохраняет старый ID при дополнении профиля и возвращает заполненный профиль без перезаписи.
  OperationRequest<LocalProfile> start(String name) =>
      OperationSequence().start((sequence) => _register(sequence, name));

  Future<LocalProfile> _register(
    OperationSequence sequence,
    String input,
  ) async {
    final name = ProfileName(input);
    final existing = await sequence.run(repository.read);
    if (existing != null && existing.isComplete) return existing;

    // Генерация и начало записи принадлежат следующему шагу scope: отмена
    // между чтением и этим шагом не создаёт новый ID и не начинает запись.
    return sequence.run(() {
      final profile = LocalProfile(
        id: existing?.id ?? ProfileId(identifiers.generate()),
        name: name,
      );
      final saving = repository.save(profile);
      return OperationRequest(
        result: saving.result.then((_) => profile),
        onCancel: saving.onCancel,
      );
    });
  }
}
