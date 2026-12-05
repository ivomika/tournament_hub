import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/screens/utility/utility_screen.dart';
import 'package:tournament_app/presentation/state/utility/utility_state.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final utilityDistributionUseCase = WidgetbookUseCase(
  name: 'distribution',
  builder: UtilityDistributionUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана ожидания или ошибки.
abstract final class UtilityDistributionUseCase {
  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}

  /// Создаёт экземпляр экрана ожидания или ошибки для предпросмотра.
  static Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    return UtilityScreen(
      state: UtilityScreenState(
        phase: UtilityPhase.loading,
        title: localizations.screenDistribution,
        heading: localizations.screenWhoCharacter,
        accent: '',
        note: localizations.screenNoRepeats,
        progressLabel: localizations.screenDealing,
      ),
      onBack: action,
      onRetry: null,
    );
  }
}
