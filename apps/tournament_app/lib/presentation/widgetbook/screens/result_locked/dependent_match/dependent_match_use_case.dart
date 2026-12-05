import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/screens/result_locked/result_locked_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с блокировкой из-за зависимого матча.
final resultLockedDependentMatchUseCase = WidgetbookUseCase(
  name: 'dependent_match',
  builder: ResultLockedDependentMatchUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние экрана заблокированного результата.
abstract final class ResultLockedDependentMatchUseCase {
  /// Создаёт экземпляр экрана заблокированного результата для предпросмотра.
  static Widget build(BuildContext context) => KeyedSubtree(
    key: const ValueKey<Type>(ResultLockedDependentMatchUseCase),
    child: ResultLockedFixture(),
  );
}
