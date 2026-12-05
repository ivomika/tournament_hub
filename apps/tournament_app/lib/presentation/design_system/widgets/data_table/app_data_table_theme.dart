import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_table_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_text_styles.dart';
import 'package:tournament_app/presentation/design_system/foundation/typography/app_type_roles.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_responsive.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_field_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_identity_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_select_metrics.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_theme.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_size.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/layout/foundation_layout.dart';

/// Параметры оформления табличных данных с учётом семантики заголовков и числовых колонок.
class AppDataTableTheme {
  /// Получает геометрию ячеек и стили текста для узкого или широкого окна.
  AppDataTableTheme.of(BuildContext context) {
    final runtimeTheme = Theme.of(context),
        runtimeSpacing = runtimeTheme.extension<AppSpacing>()!,
        runtimeControlMetrics = runtimeTheme.extension<AppControlMetrics>()!,
        runtimeResponsive = runtimeTheme.extension<AppResponsive>()!,
        runtimeIdentityMetrics = runtimeTheme.extension<AppIdentityMetrics>()!,
        runtimeFieldMetrics = runtimeTheme.extension<AppFieldMetrics>()!,
        roles = runtimeTheme.extension<AppTypeRoles>()!,
        styles = AppTextStyles(runtimeTheme);
    desktop =
        MediaQuery.sizeOf(context).width >
        runtimeResponsive.mobileToDesktopWidth;
    captionStyle = styles.caption.copyWith(
      color: runtimeTheme.colorScheme.onSurfaceVariant,
    );
    headerStyle = captionStyle;
    cellStyle = styles.label.copyWith(
      color: runtimeTheme.colorScheme.onSurface,
    );
    padding = EdgeInsets.symmetric(
      vertical: desktop ? runtimeSpacing.space16 : runtimeSpacing.space8,
      horizontal: desktop ? runtimeSpacing.space8 : runtimeSpacing.space0,
    );
    captionGap = runtimeSpacing.space16;
    minNumericWidth = runtimeSpacing.space32;
    identityGap = runtimeSpacing.space8;
    zero = runtimeControlMetrics.zero;
    fullWidth = runtimeTheme.extension<FoundationLayout>()!.fullWidth;
    start = runtimeFieldMetrics.start;
    stretch = runtimeFieldMetrics.stretch;
    leading = runtimeIdentityMetrics.textLeading;
    trailing = runtimeTheme.extension<AppTableMetrics>()!.trailing;
    verticalAlignment = runtimeTheme
        .extension<AppTableMetrics>()!
        .verticalAlignment;
    final primary = roles.interfaceStyle(
      runtimeTheme.textTheme.labelLarge!.copyWith(
        height: runtimeTheme.extension<AppSelectMetrics>()!.sheetTitleLine,
        color: runtimeTheme.colorScheme.onSurface,
      ),
    );
    final secondary = roles.interfaceStyle(
      runtimeTheme.textTheme.bodySmall!.copyWith(
        fontWeight: runtimeTheme.extension<AppSelectMetrics>()!.selectedWeight,
        color: runtimeTheme.colorScheme.onSurfaceVariant,
      ),
    );
    final avatar = AppAvatarTheme.of(
      context,
      AppAvatarSize.small,
      AppAvatarShape.tile,
    );
    identity = AppIdentityTheme(
      avatar: avatar,
      size: AppAvatarSize.small,
      shape: AppAvatarShape.tile,
      primary: primary,
      secondary: secondary,
      gap: runtimeSpacing.space8,
      textGap: runtimeSpacing.space4,
      leading: runtimeIdentityMetrics.leading,
      stretch: runtimeIdentityMetrics.stretch,
      center: runtimeControlMetrics.centerCross,
      textAlign: runtimeIdentityMetrics.textLeading,
    );
  }

  /// Признак широкой раскладки, вычисленный по ширине окна.
  late final bool desktop;

  /// Вертикальное выравнивание значений в ячейке.
  late final TableCellVerticalAlignment verticalAlignment;

  /// Стиль подписи над таблицей.
  late final TextStyle captionStyle;

  /// Стиль заголовка колонки.
  late final TextStyle headerStyle;

  /// Стиль текстового значения ячейки.
  late final TextStyle cellStyle;

  /// Внутренние отступы между содержимым и краями поверхности.
  late final EdgeInsets padding;

  /// Интервал между подписью и таблицей.
  late final double captionGap;

  /// Минимальная ширина колонки с выравниванием чисел к краю.
  late final double minNumericWidth;

  /// Отступ между аватаром и текстом ячейки участника.
  late final double identityGap;

  /// Нулевой токен для оси без отступа или смещения.
  late final double zero;

  /// Параметр заполнения доступной ширины таблицы.
  late final double fullWidth;

  /// Выравнивание содержимого к началу поперечной оси.
  late final CrossAxisAlignment start;

  /// Выравнивание с заполнением доступной ширины или высоты поперечной оси.
  late final CrossAxisAlignment stretch;

  /// Выравнивание к началу строки в текущем направлении текста.
  late final TextAlign leading;

  /// Выравнивание к концу строки в текущем направлении текста.
  late final TextAlign trailing;

  /// Тема подписи и аватара участника.
  late final AppIdentityTheme identity;
}
