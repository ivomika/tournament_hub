import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/share_link/app_share_link_theme.dart';
import 'package:tournament_app/presentation/design_system/components/button/app_button.dart';
import 'package:tournament_app/presentation/design_system/components/button/app_button_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';

/// Показывает адрес подключения и передаёт запрос копирования внешнему обработчику.
class AppShareLink extends StatelessWidget {
  /// Принимает подпись назначения адреса и делегирует копирование внешнему обработчику.
  const AppShareLink({
    required this.role,
    required this.address,
    required this.copyLabel,
    required this.onCopy,
    this.copyFocusNode,
    super.key,
  });

  /// Подпись роли, для которой предназначен адрес подключения.
  final String role;

  /// Адрес, который отображается пользователю в качестве данных.
  final String address;

  /// Локализованное название кнопки копирования.
  final String copyLabel;

  /// Запрашивает копирование адреса. При null действие недоступно.
  final VoidCallback? onCopy;

  /// Внешний узел фокуса кнопки копирования.
  final FocusNode? copyFocusNode;

  @override
  Widget build(BuildContext context) {
    final appearance = AppShareLinkTheme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: appearance.background,
        borderRadius: appearance.radius,
      ),
      child: Padding(
        padding: appearance.padding,
        child: Row(
          children: [
            Expanded(
              child: Text(
                '$role\n${address.replaceAll('/', '/\u2060')}',
                semanticsLabel: '$role\n$address',
                style: appearance.style,
              ),
            ),
            SizedBox(width: appearance.gap),
            AppButton(
              label: copyLabel,
              kind: AppButtonKind.shareIcon,
              glyph: AppGlyph.shareLink,
              onPressed: onCopy,
              focusNode: copyFocusNode,
            ),
          ],
        ),
      ),
    );
  }
}
