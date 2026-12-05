import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/progress_indicator/app_progress_indicator.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Показывает воспроизводимое состояние индикатора хода операции при заданных входных данных.
class ProgressFixture extends StatelessWidget {
  /// Задаёт условия воспроизведения фазы индикатора для визуальной проверки.
  const ProgressFixture({this.frozen = false, this.reduced = false, super.key});

  /// Останавливает ticker и задаёт фиксированный кадр для снимка.
  final bool frozen;

  /// Включает системное ограничение анимации для демонстрации реакции индикатора.
  final bool reduced;
  @override
  Widget build(BuildContext context) => MediaQuery(
    data: MediaQuery.of(context).copyWith(disableAnimations: reduced || frozen),
    child: TickerMode(
      enabled: !frozen,
      child: AppProgressIndicator(
        semanticLabel: FoundationLocalizations.of(context).progressLoading,
      ),
    ),
  );
}
