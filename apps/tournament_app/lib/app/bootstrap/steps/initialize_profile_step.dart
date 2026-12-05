import 'package:tournament_app/app/bootstrap/execution/bootstrap_failure_reason.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_resource.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_step.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_step_exception.dart';
import 'package:tournament_app/app/bootstrap/steps/profile_bootstrap_context.dart';
import 'package:tournament_app/app/composition/dependencies/app_loggers.dart';
import 'package:tournament_app/app/composition/lifecycle/app_profile_session.dart';
import 'package:tournament_app/domain/domain.dart';

/// Загружает сохранённый профиль и создаёт наблюдаемую сессию после старта интерфейса.
final class InitializeProfileStep
    implements BootstrapStep<AppLoggers, ProfileBootstrapContext> {
  /// Подключает доменные контракты чтения, записи и генерации идентификаторов.
  const InitializeProfileStep({
    required this.repository,
    required this.identifiers,
  });

  /// Доступ к сохранённому профилю через доменный контракт.
  final ProfileRepositoryPort repository;

  /// Генератор идентификаторов, передаваемый сценариям профиля.
  final IdentifierGeneratorPort identifiers;

  @override
  BootstrapPlacement get placement => BootstrapPlacement.afterApplication;

  @override
  OperationRequest<BootstrapResource<ProfileBootstrapContext>> start(
    AppLoggers input,
  ) => OperationSequence().start((sequence) => _load(sequence, input));

  Future<BootstrapResource<ProfileBootstrapContext>> _load(
    OperationSequence sequence,
    AppLoggers loggers,
  ) async {
    try {
      final profile = await sequence.run(LoadProfileUseCase(repository).start);
      final session = AppProfileSession(
        profile: profile,
        repository: repository,
        identifiers: identifiers,
        logger: loggers.profile,
      );
      return BootstrapResource(
        value: ProfileBootstrapContext(loggers: loggers, profile: session),
        onClose: session.close,
      );
    } on ProfileException catch (error) {
      throw BootstrapStepException(
        BootstrapFailureReason.dependencyUnavailable,
        retryAllowed: true,
        cause: error,
      );
    }
  }
}
