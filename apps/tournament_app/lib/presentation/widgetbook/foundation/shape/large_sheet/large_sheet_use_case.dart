import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/foundation/shape/sheet/sheet_use_case.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final shapeLargeSheetUseCase = WidgetbookUseCase(
  name: 'Sheet / upper corners32',
  builder: ShapeLargeSheetUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние форм поверхностей.
abstract final class ShapeLargeSheetUseCase {
  /// Создаёт экземпляр форм поверхностей для предпросмотра.
  static Widget build(BuildContext context) =>
      const ShapeSheetFixture(large: true);
}
