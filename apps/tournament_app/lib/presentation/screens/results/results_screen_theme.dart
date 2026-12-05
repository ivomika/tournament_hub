import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';

/// Токены экрана итоговых мест турнира, разрешаемые один раз для заданного контекста.
class ResultsScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов экрана итоговых мест турнира для заданной конфигурации.
  ResultsScreenTheme.of(BuildContext context) : super.of(context) {
    final appearance = Theme.of(context),
        runtimeSpacing = appearance.extension<AppSpacing>()!;
    contextTitle = appearance.textTheme.headlineLarge!.copyWith(
      fontSize: desktop
          ? resultsContextTitleSize
          : appearance.textTheme.titleLarge!.fontSize,
    );
    linkPadding = EdgeInsets.symmetric(
      horizontal: runtimeSpacing.space24,
      vertical: runtimeSpacing.space4,
    );
  }

  /// Стиль заголовка блока со сведениями о турнире.
  late final TextStyle contextTitle;

  /// Отступы действия для открытия турнирной сетки из итогов.
  late final EdgeInsets linkPadding;
}
