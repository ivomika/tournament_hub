import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/screens/utility/utility_screen.dart';
import 'package:tournament_app/presentation/state/utility/utility_state.dart';

/// Публикует в Widgetbook демонстрационный образец после неудачного действия.
final utilityErrorUseCase = WidgetbookUseCase(
  name: 'error',
  builder: UtilityErrorUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана ожидания или ошибки.
abstract final class UtilityErrorUseCase {
  /// Передаёт владельцу запрос возврата с текущего шага.
  static void back() {}

  /// Передаёт владельцу запрос на повтор выполнявшегося действия.
  static void retry() {}

  /// Создаёт экземпляр экрана ожидания или ошибки для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(UtilityErrorUseCase),
    child: UtilityScreen(
      state: const UtilityScreenState(phase: UtilityPhase.error),
      onBack: back,
      onRetry: retry,
    ),
  );
}
