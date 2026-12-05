import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';

/// Токены экрана чемпиона, разрешаемые один раз для заданного контекста.
class ChampionScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов экрана чемпиона для заданной конфигурации.
  ChampionScreenTheme.of(BuildContext context) : super.of(context) {
    final appearance = Theme.of(context),
        runtimeSpacing = appearance.extension<AppSpacing>()!;
    final base = AppIdentityTheme.of(
      context,
      AppIdentityKind.character,
      AppIdentityLayout.stacked,
      MediaQuery.sizeOf(context).width,
    );
    championIdentity = base.copyWith(
      avatar: base.avatar.copyWith(
        extent: desktop ? championDesktopAvatar : championMobileAvatar,
        typography: base.avatar.typography.copyWith(
          fontSize: desktop
              ? championDesktopNameSize
              : appearance.textTheme.displayLarge!.fontSize,
        ),
      ),
      primary: base.primary.copyWith(
        fontSize: desktop ? championDesktopNameSize : championMobileNameSize,
      ),
      secondary: desktop
          ? caption
          : appearance.textTheme.bodyMedium!.copyWith(
              fontSize: appearance.textTheme.titleLarge!.fontSize,
            ),
      leading: centerCross,
      textAlign: centerText,
      gap: runtimeSpacing.space16,
      textGap: runtimeSpacing.space16,
    );
    contextTitle = appearance.textTheme.headlineSmall!.copyWith(
      fontSize: championContextTitleSize,
    );
    contextAlignment = Alignment(topLeft.x, bottomAlign.y);
    heroGap = runtimeSpacing.space32;
    award = appearance.textTheme.labelLarge!.copyWith(
      color: appearance.colorScheme.primary,
    );
  }

  /// Тема крупного портрета и имени чемпиона.
  late final AppIdentityTheme championIdentity;

  /// Промежуток между портретом и текстом блока чемпиона.
  late final double heroGap;

  /// Стиль подписи награды над профилем чемпиона.
  late final TextStyle award;

  /// Стиль заголовка блока со сведениями о турнире.
  late final TextStyle contextTitle;

  /// Выравнивание блока со сведениями о завершённом турнире.
  late final Alignment contextAlignment;
}
