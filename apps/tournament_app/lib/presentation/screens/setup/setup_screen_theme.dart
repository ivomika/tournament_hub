import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';

/// Токены настройки турнира, разрешаемые один раз для заданного контекста.
class SetupScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов настройки турнира для заданной конфигурации.
  SetupScreenTheme.of(BuildContext context) : super.of(context) {
    final runtimeSpacing = Theme.of(context).extension<AppSpacing>()!;
    formatHeight = utilityHeight * textScaleFactor;
    panePadding = EdgeInsets.all(runtimeSpacing.space24);
    layoutGap = desktop ? runtimeSpacing.space20 : runtimeSpacing.space24;
    formatStyle = desktop ? Theme.of(context).textTheme.displayLarge! : heading;
  }

  /// Внутренние отступы панели параметров турнира.
  late final EdgeInsets panePadding;

  /// Промежуток между колонками параметров формы.
  late final double layoutGap;

  /// Высота элемента выбора формата турнира.
  late final double formatHeight;

  /// Стиль подписи формата в элементе выбора.
  late final TextStyle formatStyle;
}
