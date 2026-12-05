import 'package:tournament_app/app/bootstrap/execution/bootstrap_plan.dart';
import 'package:tournament_app/app/bootstrap/steps/bootstrap_start.dart';
import 'package:tournament_app/app/bootstrap/steps/initialize_logging_step.dart';
import 'package:tournament_app/app/bootstrap/steps/initialize_navigation_step.dart';
import 'package:tournament_app/app/bootstrap/steps/initialize_profile_step.dart';
import 'package:tournament_app/app/composition/dependencies/app_loggers.dart';
import 'package:tournament_app/app/navigation/coordination/app_navigation_session.dart';
import 'package:tournament_app/domain/domain.dart';
import 'package:tournament_app/infrastructure/base/identifiers/adapters/uuid_identifier_adapter.dart';
import 'package:tournament_app/infrastructure/base/storage/adapters/preferences_key_value_storage_adapter.dart';
import 'package:tournament_app/infrastructure/profile/adapters/stored_profile_adapter.dart';

/// Собирает штатный план и привязывает доменные зависимости к инфраструктуре.
abstract final class ApplicationBootstrapPlan {
  /// Создаёт план логирования, профиля и навигации. Неуказанные зависимости используют штатные адаптеры.
  static BootstrapPlan<AppNavigationSession> create({
    AppLoggers? loggers,
    ProfileRepositoryPort? profileRepository,
    IdentifierGeneratorPort? identifierGenerator,
  }) => BootstrapPlan.seed(const BootstrapStart())
      .then(InitializeLoggingStep(loggers: loggers))
      .then(
        InitializeProfileStep(
          repository:
              profileRepository ??
              StoredProfileAdapter(
                storage: PreferencesKeyValueStorageAdapter(),
              ),
          identifiers: identifierGenerator ?? UuidIdentifierAdapter(),
        ),
      )
      .then(const InitializeNavigationStep());
}
