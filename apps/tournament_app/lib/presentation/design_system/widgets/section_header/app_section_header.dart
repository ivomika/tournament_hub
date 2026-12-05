import 'package:tournament_app/presentation/design_system/widgets/section_header/app_header_action.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/section_header/app_section_header_theme.dart';
import 'package:tournament_app/presentation/design_system/components/button/app_button.dart';
import 'package:tournament_app/presentation/design_system/components/button/app_button_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';
export 'package:tournament_app/presentation/design_system/widgets/section_header/app_header_action.dart';

/// Собирает заголовок раздела из названия, кнопки возврата и дополнительного действия.
class AppSectionHeader extends StatelessWidget {
  /// Принимает локализованные подписи. Возможность нажать боковые действия зависит от их callbacks.
  const AppSectionHeader({
    required this.title,
    required this.backLabel,
    required this.onBack,
    this.action,
    this.leadingGlyph,
    super.key,
  });

  /// Основной заголовок раздела, который виден пользователю.
  final String title;

  /// Локализованная подпись действия возврата для доступности.
  final String backLabel;

  /// Запрашивает возврат. При null кнопка возврата недоступна.
  final VoidCallback? onBack;

  /// Необязательное действие справа от заголовка.
  final AppHeaderAction? action;

  /// Значок перед заголовком. При null используется штатный знак возврата.
  final AppGlyph? leadingGlyph;
  AppButtonKind _resolveActionKind() {
    if (action?.kind == AppHeaderActionKind.save) {
      return AppButtonKind.accentIcon;
    }
    return AppButtonKind.icon;
  }

  @override
  Widget build(BuildContext context) {
    final appearance = AppSectionHeaderTheme.of(context);
    return Row(
      children: [
        SizedBox.square(
          dimension: appearance.slot,
          child: AppButton(
            label: backLabel,
            kind: AppButtonKind.icon,
            glyph: leadingGlyph ?? AppGlyph.back,
            onPressed: onBack,
          ),
        ),
        SizedBox(width: appearance.gap),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              style: appearance.style,
              textAlign: appearance.textAlign,
            ),
          ),
        ),
        SizedBox(width: appearance.gap),
        SizedBox.square(
          dimension: appearance.slot,
          child: action == null
              ? null
              : AppButton(
                  label: action!.label,
                  kind: _resolveActionKind(),
                  glyph: action!.kind.glyph,
                  onPressed: action!.onPressed,
                ),
        ),
      ],
    );
  }
}
