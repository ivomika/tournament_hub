import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/screens/bootstrap/bootstrap_screen.dart';
import 'package:tournament_app/presentation/state/bootstrap/bootstrap_state.dart';
export 'package:tournament_app/presentation/state/bootstrap/bootstrap_state.dart';

/// Показывает воспроизводимое состояние экрана инициализации приложения при заданных входных данных.
class BootstrapFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец экрана инициализации приложения для визуального сценария.
  const BootstrapFixture({
    required this.phase,
    this.problem = BootstrapProblem.general,
    this.onRetry = retry,
    this.currentStep,
    super.key,
  });

  /// Текущая фаза сценария, по которой экран выбирает доступные действия и подсказки.
  final BootstrapPhase phase;

  /// Причина текущего сбоя, которую экран переводит в пользовательское сообщение.
  final BootstrapProblem problem;

  /// Запускает повтор текущего действия после сбоя.
  final VoidCallback? onRetry;

  /// Видимый пользователю шаг. При null отдельная подпись шага скрыта.
  final BootstrapCurrentStep? currentStep;

  /// Передаёт владельцу запрос на повтор выполнявшегося действия.
  static void retry() {}
  @override
  Widget build(BuildContext context) => BootstrapScreen(
    state: BootstrapScreenState(
      phase: phase,
      problem: problem,
      currentStep: currentStep,
    ),
    onRetry: onRetry,
  );
}
