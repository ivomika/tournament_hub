import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Обеспечивает безопасную область и адаптивные поля для содержимого экрана.
class AppScreenCanvas extends StatelessWidget {
  /// Позволяет подключить экран с внутренними полями и прокруткой широкой раскладки.
  const AppScreenCanvas({
    required this.child,
    this.padded = true,
    this.scrollDesktop = false,
    super.key,
  });

  /// Содержимое, которое размещается в этой области.
  final Widget child;

  /// Добавляет токенизированный внешний отступ содержимого.
  final bool padded;

  /// Разрешает прокрутку на широкой раскладке при нехватке высоты.
  final bool scrollDesktop;

  @override
  Widget build(BuildContext context) {
    final appearance = AppScreenLayoutTheme.of(context),
        localizations = FoundationLocalizations.of(context);
    return Scaffold(
      backgroundColor: appearance.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: appearance.stretch,
          children: [
            if (appearance.desktop)
              Container(
                decoration: BoxDecoration(border: appearance.brandBorder),
                height: appearance.brandHeight,
                child: Padding(
                  padding: appearance.brandInset,
                  child: Align(
                    alignment: appearance.centerAlign,
                    child: Row(
                      children: [
                        RichText(
                          text: TextSpan(
                            style: appearance.brand,
                            children: [
                              TextSpan(text: localizations.screenBrand),
                              TextSpan(
                                text: localizations.screenBrandAccent,
                                style: appearance.accentBrand,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            Expanded(
              child: Padding(
                padding: padded
                    ? appearance.inset
                    : EdgeInsets.all(appearance.zero),
                child: scrollDesktop && appearance.desktop
                    ? LayoutBuilder(
                        builder: (context, constraints) =>
                            SingleChildScrollView(
                              child: SizedBox(
                                height:
                                    constraints.maxHeight <
                                        appearance.scaledDesktopContentMinHeight
                                    ? appearance.scaledDesktopContentMinHeight
                                    : constraints.maxHeight,
                                child: child,
                              ),
                            ),
                      )
                    : child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
