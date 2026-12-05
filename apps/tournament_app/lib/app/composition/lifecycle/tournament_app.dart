import 'package:flutter/material.dart';
import 'package:tournament_app/app/navigation/coordination/app_navigation_scope.dart';
import 'package:tournament_app/app/navigation/coordination/app_navigation_session.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Корневая оболочка приложения с общей темой, локализацией и роутером.
class TournamentApp extends StatefulWidget {
  /// Подключает переданную сессию или создаёт собственную для запуска без bootstrap.
  const TournamentApp({required this.theme, this.navigation, super.key});

  /// Тема, общая для всех маршрутов приложения.
  final ThemeData theme;

  /// Внешняя навигационная сессия. При null оболочка владеет созданной ею сессией.
  final AppNavigationSession? navigation;

  @override
  State<TournamentApp> createState() => _TournamentAppState();
}

class _TournamentAppState extends State<TournamentApp> {
  late final _navigation = widget.navigation ?? AppNavigationSession();

  @override
  void dispose() {
    if (widget.navigation == null) _navigation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppNavigationScope(
    session: _navigation,
    child: MaterialApp.router(
      theme: widget.theme,
      localizationsDelegates: FoundationLocalizations.localizationsDelegates,
      supportedLocales: FoundationLocalizations.supportedLocales,
      routerConfig: _navigation.router,
    ),
  );
}
