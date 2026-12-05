import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon_theme.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';

/// Токены главного экрана, разрешаемые один раз для заданного контекста.
class HomeScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов главного экрана для заданной конфигурации.
  HomeScreenTheme.of(BuildContext context) : super.of(context) {
    final runtimeSpacing = Theme.of(context).extension<AppSpacing>()!;
    emptyPadding = EdgeInsets.all(
      desktop ? simplePadding : runtimeSpacing.space0,
    );
    emptyActionPadding = EdgeInsets.only(
      left: desktop ? runtimeSpacing.space32 : runtimeSpacing.space0,
      right: desktop ? runtimeSpacing.space32 : runtimeSpacing.space0,
      bottom: desktop ? runtimeSpacing.space32 : runtimeSpacing.space0,
    );
    ornamentLine = runtimeSpacing.space48;
    ornamentColor = Theme.of(context).colorScheme.outline;
    trophySize = AppIconSize.large;
    homeGap = desktop
        ? Theme.of(context).extension<AppSpacing>()!.space20
        : gap;
    meta = body.copyWith(fontSize: homeMetaSize);
    stageStyle = Theme.of(context).textTheme.bodyLarge!
        .copyWith(color: muted.color);
    heroPadding = EdgeInsets.all(
      Theme.of(context).extension<AppSpacing>()!.space48,
    );
  }

  /// Внутренний отступ верхней области главного экрана.
  late final EdgeInsets heroPadding;

  /// Внутренний отступ композиции при отсутствии турнира.
  late final EdgeInsets emptyPadding;

  /// Внутренний отступ области создания первого турнира.
  late final EdgeInsets emptyActionPadding;

  /// Толщина декоративного разделителя главного экрана.
  late final double ornamentLine;

  /// Цветовой токен темы для соответствующей части компонента.
  late final Color ornamentColor;

  /// Размер иконки кубка в композиции главного экрана.
  late final AppIconSize trophySize;

  /// Расстояние между верхней областью и карточкой турнира.
  late final double homeGap;

  /// Стиль дополнительных сведений о текущем турнире.
  late final TextStyle meta;

  /// Стиль подписи текущего этапа турнира.
  late final TextStyle stageStyle;
}
