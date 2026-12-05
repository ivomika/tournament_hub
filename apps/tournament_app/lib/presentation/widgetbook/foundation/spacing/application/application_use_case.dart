import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/components/surface/app_surface.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
part 'package:tournament_app/presentation/widgetbook/foundation/spacing/application/spacing_application_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final spacingApplicationUseCase = WidgetbookUseCase(
  name: 'Inset / identity gap',
  builder: SpacingApplicationUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние системы отступов.
abstract final class SpacingApplicationUseCase {
  /// Создаёт экземпляр системы отступов для предпросмотра.
  static Widget build(BuildContext context) =>
      const SpacingApplicationFixture();
}
