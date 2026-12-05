import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_modal_canvas_theme.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity_theme.dart';
import 'package:tournament_app/presentation/design_system/components/surface/app_surface_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/shape/app_shape.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';

/// Токены формы результата схватки, разрешаемые один раз для заданного контекста.
class MatchResultScreenTheme extends AppModalCanvasTheme {
  /// Фиксирует набор токенов формы результата схватки для заданной конфигурации.
  MatchResultScreenTheme.of(BuildContext context) : super.of(context) {
    final appearance = Theme.of(context),
        runtimeSpacing = appearance.extension<AppSpacing>()!,
        shape = appearance.extension<AppShape>()!;
    final base = AppIdentityTheme.of(
      context,
      AppIdentityKind.character,
      AppIdentityLayout.stacked,
      MediaQuery.sizeOf(context).width,
    );
    playerIdentity = base.copyWith(
      avatar: base.avatar.copyWith(
        extent: desktop ? resultDesktopAvatar : matchMobileAvatar,
      ),
      leading: centerCross,
      textAlign: centerText,
      primary: base.primary.copyWith(
        fontSize: desktop
            ? appearance.textTheme.titleLarge!.fontSize
            : (MediaQuery.sizeOf(context).width * matchMobileNameFactor).clamp(
                appearance.textTheme.bodyMedium!.fontSize!,
                appearance.textTheme.titleLarge!.fontSize!,
              ),
      ),
    );
    sheetSurface = AppSurfaceTheme(
      color: appearance.colorScheme.surface,
      radius: desktop
          ? shape.surface
          : BorderRadius.only(
              topLeft: shape.panel.topLeft,
              topRight: shape.panel.topRight,
            ),
      padding: EdgeInsets.all(
        desktop ? runtimeSpacing.space32 : runtimeSpacing.space24,
      ),
    );
    outcomeHeight =
        appearance.textTheme.bodySmall!.fontSize! * resultOutcomeFactor;
  }

  /// Тема портрета и имени участника в форме результата.
  late final AppIdentityTheme playerIdentity;

  /// Оформление поверхности панели ввода результата.
  late final AppSurfaceTheme sheetSurface;

  /// Высота элемента выбора исхода схватки.
  late final double outcomeHeight;
}
