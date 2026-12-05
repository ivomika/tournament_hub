import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/components/surface/app_surface.dart';
import 'package:tournament_app/presentation/design_system/components/surface/app_surface_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/shape/sheet/shape_sheet_fixture.dart';

/// Публикует в Widgetbook демонстрационный образец с открытым нижним листом.
final shapeSheetUseCase = WidgetbookUseCase(
  name: 'Sheet / upper corners',
  builder: ShapeSheetUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние форм поверхностей.
abstract final class ShapeSheetUseCase {
  /// Создаёт экземпляр форм поверхностей для предпросмотра.
  static Widget build(BuildContext context) => const ShapeSheetFixture();
}
