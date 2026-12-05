import 'package:tournament_app/app/bootstrap/execution/bootstrap_resource.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_step.dart';
import 'package:tournament_app/app/bootstrap/steps/bootstrap_start.dart';
import 'package:tournament_app/app/composition/dependencies/app_loggers.dart';
import 'package:tournament_app/domain/domain.dart';

/// Подготавливает получателей диагностики до запуска интерфейса.
final class InitializeLoggingStep
    implements BootstrapStep<BootstrapStart, AppLoggers> {
  /// Принимает заранее собранные логгеры либо создаёт вывод в консоль.
  const InitializeLoggingStep({this.loggers});

  /// Подменяемые получатели событий. При null используется консоль.
  final AppLoggers? loggers;

  @override
  BootstrapPlacement get placement => BootstrapPlacement.beforeApplication;

  @override
  OperationRequest<BootstrapResource<AppLoggers>> start(BootstrapStart input) {
    final resource = BootstrapResource(value: loggers ?? AppLoggers.console());
    return OperationRequest(
      result: Future.value(resource),
      onCancel: resource.close,
    );
  }
}
