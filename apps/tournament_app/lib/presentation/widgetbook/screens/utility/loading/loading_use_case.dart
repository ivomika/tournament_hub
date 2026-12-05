import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/screens/utility/utility_screen.dart';
import 'package:tournament_app/presentation/state/utility/utility_state.dart';

/// Публикует в Widgetbook демонстрационный образец пока обязательная операция выполняется.
final utilityLoadingUseCase = WidgetbookUseCase(
  name: 'loading',
  builder: UtilityLoadingUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана ожидания или ошибки.
abstract final class UtilityLoadingUseCase {
  /// Передаёт владельцу запрос возврата с текущего шага.
  static void back() {}

  /// Создаёт экземпляр экрана ожидания или ошибки для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(UtilityLoadingUseCase),
    child: UtilityScreen(
      state: const UtilityScreenState(phase: UtilityPhase.loading),
      onBack: back,
      onRetry: null,
    ),
  );
}
