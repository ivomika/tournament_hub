import 'package:tournament_app/app/bootstrap/execution/bootstrap_resource.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_step.dart';
import 'package:tournament_app/app/bootstrap/steps/profile_bootstrap_context.dart';
import 'package:tournament_app/app/navigation/coordination/app_navigation_session.dart';
import 'package:tournament_app/app/navigation/routes/app_routes.dart';
import 'package:tournament_app/domain/domain.dart';

/// Создаёт навигационную сессию из загруженного профиля и логгеров после старта UI.
final class InitializeNavigationStep
    implements BootstrapStep<ProfileBootstrapContext, AppNavigationSession> {
  /// Создаёт шаг, готовый принять контекст успешно загруженного профиля.
  const InitializeNavigationStep();

  @override
  BootstrapPlacement get placement => BootstrapPlacement.afterApplication;

  @override
  OperationRequest<BootstrapResource<AppNavigationSession>> start(
    ProfileBootstrapContext input,
  ) {
    final navigation = AppNavigationSession(
      logger: input.loggers.navigation,
      profile: input.profile,
      initialRoute: input.profile.profile?.isComplete == true
          ? const HomeRoute()
          : const RegistrationRoute(),
    );
    final owner = _NavigationOwner(navigation);
    final resource = BootstrapResource(value: navigation, onClose: owner.close);
    return OperationRequest(
      result: Future.value(resource),
      onCancel: resource.close,
    );
  }
}

final class _NavigationOwner {
  const _NavigationOwner(this.navigation);

  final AppNavigationSession navigation;

  Future<void> close() => Future<void>.sync(navigation.dispose);
}
