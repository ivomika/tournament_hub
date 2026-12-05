import 'package:tournament_app/domain/base/exceptions/operation_aborted.dart';
import 'package:tournament_app/domain/base/models/operation_request.dart';
import 'package:tournament_app/domain/base/models/operation_sequence.dart';
import 'package:tournament_app/domain/base/ports/identifier_generator_port.dart';
import 'package:tournament_app/domain/logging/models/profile_logger.dart';
import 'package:tournament_app/domain/profile/entity/local_profile.dart';
import 'package:tournament_app/domain/profile/exceptions/profile_exception.dart';
import 'package:tournament_app/domain/profile/models/profile_failure_reason.dart';
import 'package:tournament_app/domain/profile/models/profile_name.dart';
import 'package:tournament_app/domain/profile/ports/profile_repository_port.dart';
import 'package:tournament_app/domain/profile/use_cases/profile_update_trace.dart';

/// Меняет имя сохранённого локального профиля с сохранением его идентичности.
final class UpdateProfileNameUseCase {
  /// Получает порты хранения и диагностики, необходимые для редактирования.
  const UpdateProfileNameUseCase({
    required this.repository,
    required this.logger,
    required this.identifiers,
  });

  /// Источник актуального снимка профиля и подтверждения записи.
  final ProfileRepositoryPort repository;

  /// Диагностика фаз чтения и записи без раскрытия имени пользователя.
  final ProfileLogger logger;

  /// Источник идентификатора попытки редактирования для связи диагностических событий.
  final IdentifierGeneratorPort identifiers;

  /// Запускает отменяемую проверку имени, чтение и условную запись.
  /// Отсутствующий профиль возвращает типизированный отказ. При неизменном имени запись пропускается.
  /// Номер попытки передаётся в диагностику повторов, которые запускает вызывающая сторона.
  OperationRequest<LocalProfile> start(String input, {int attempt = 1}) {
    final trace = ProfileUpdateTrace(
      logger: logger,
      execution: identifiers.generate(),
      attempt: attempt,
    );
    return OperationSequence().start(
      (sequence) => _update(sequence, input, trace),
    );
  }

  Future<LocalProfile> _update(
    OperationSequence sequence,
    String input,
    ProfileUpdateTrace trace,
  ) async {
    trace.started();
    try {
      final name = ProfileName(input);
      final existing = await sequence.run(() {
        trace.reading();
        return repository.read();
      });
      trace.readCompleted(found: existing != null);
      if (existing == null) {
        throw const ProfileException(ProfileFailureReason.notFound);
      }
      if (name == existing.name) {
        trace.succeeded(changed: false);
        return existing;
      }
      final updated = LocalProfile(id: existing.id, name: name);
      await sequence.run(() {
        trace.writing();
        return repository.save(updated);
      });
      trace.succeeded(changed: true);
      return updated;
    } on OperationAborted {
      trace.cancelled();
      rethrow;
    } catch (error, stackTrace) {
      if (error is ProfileException &&
          (error.reason == ProfileFailureReason.invalidName ||
              error.reason == ProfileFailureReason.notFound)) {
        trace.rejected(error.reason);
      } else {
        trace.failed(error, stackTrace);
      }
      rethrow;
    }
  }
}
