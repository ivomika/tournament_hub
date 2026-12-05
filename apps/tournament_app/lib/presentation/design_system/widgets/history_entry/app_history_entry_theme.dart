import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity_theme.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_size.dart';
import 'package:tournament_app/presentation/design_system/foundation/borders/app_border_metrics.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';

/// Параметры оформления записи истории турнира с датой и победителем.
class AppHistoryEntryTheme extends AppScreenLayoutTheme {
  /// Выбирает высоту и оформление карточки с учётом выделенного варианта.
  AppHistoryEntryTheme.of(BuildContext context, bool prominent)
    : super.of(context) {
    final runtimeSpacing = Theme.of(context).extension<AppSpacing>()!,
        runtimeBorderMetrics = Theme.of(context).extension<AppBorderMetrics>()!;
    minHeight = _resolveHeight(prominent);
    padding = EdgeInsets.symmetric(
      horizontal: desktop ? runtimeSpacing.space32 : zero,
      vertical: runtimeSpacing.space24,
    );
    decoration = BoxDecoration(
      color: desktop ? surface : background,
      borderRadius: desktop ? radius : null,
      border: desktop
          ? null
          : Border(
              bottom: BorderSide(
                color: Theme.of(context).colorScheme.outlineVariant,
                width: runtimeBorderMetrics.hairline,
              ),
            ),
    );
    final base = AppIdentityTheme.of(
      context,
      AppIdentityKind.character,
      AppIdentityLayout.inline,
      MediaQuery.sizeOf(context).width,
      avatarSize: desktop ? AppAvatarSize.medium : null,
    );
    identity = desktop
        ? base.copyWith(primary: base.primary.copyWith(fontSize: homeMetaSize))
        : base;
  }
  double _resolveHeight(bool prominent) {
    if (!desktop) return zero;
    if (prominent) {
      return historyProminentHeight;
    } else {
      return historyCardHeight;
    }
  }

  /// Минимальная высота элемента в логических пикселях.
  late final double minHeight;

  /// Внутренние отступы между содержимым и краями поверхности.
  late final EdgeInsets padding;

  /// Оформление фоновой поверхности, рамки и скругления элемента.
  late final BoxDecoration decoration;

  /// Тема подписи и аватара участника.
  late final AppIdentityTheme identity;
}
