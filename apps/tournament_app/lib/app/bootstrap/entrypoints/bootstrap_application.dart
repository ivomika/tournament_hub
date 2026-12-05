import 'package:flutter/material.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_gate.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_runner.dart';
import 'package:tournament_app/app/bootstrap/execution/bootstrap_session.dart';
import 'package:tournament_app/app/composition/lifecycle/tournament_app.dart';
import 'package:tournament_app/app/navigation/coordination/app_navigation_session.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Связывает исполнение bootstrap с экраном ожидания и основным приложением.
class BootstrapApplication extends StatelessWidget {
  /// Создаёт оболочку с исполнителем, который передаст готовую навигационную сессию.
  const BootstrapApplication({
    required this.runner,
    required this.theme,
    super.key,
  });

  /// Владелец последовательности запуска и всех приобретённых ресурсов.
  final BootstrapRunner<AppNavigationSession> runner;

  /// Единая тема экрана запуска и основного приложения.
  final ThemeData theme;

  @override
  Widget build(BuildContext context) => BootstrapGate<AppNavigationSession>(
    runner: runner,
    readyBuilder: _ready,
    shellBuilder: _shell,
  );

  Widget _ready(
    BuildContext context,
    BootstrapSession<AppNavigationSession> session,
  ) => TournamentApp(theme: theme, navigation: session.value);

  Widget _shell(BuildContext context, Widget content) => MaterialApp(
    theme: theme,
    localizationsDelegates: FoundationLocalizations.localizationsDelegates,
    supportedLocales: FoundationLocalizations.supportedLocales,
    home: content,
  );
}
