import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_tile.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
export 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_tile.dart';

/// Размещает подготовленные области экрана по ширине окна. Содержимое и действия передаёт вызывающая сторона.
class AppScreenLayout extends StatelessWidget {
  /// Принимает обязательную основную область и необязательные зоны заголовка, второго блока и подвала.
  const AppScreenLayout({
    required this.primary,
    this.header,
    this.secondary,
    this.footer,
    this.brand = true,
    this.centerPrimary = false,
    this.primarySurface = true,
    super.key,
  });

  /// Основная область экрана, размещаемая первой в порядке чтения.
  final Widget primary;

  /// Отдельная зона заголовка. При null экран открывается без неё.
  final Widget? header;

  /// Дополнительная область: рядом на широком экране, ниже на узком. При null область отсутствует.
  final Widget? secondary;

  /// Подвал экрана. В широкой раскладке находится в правой панели, в узкой — под основной областью.
  final Widget? footer;

  /// Показывает фирменный верхний блок в широкой раскладке.
  final bool brand;

  /// В узкой раскладке отдаёт основной области свободную высоту без общей прокрутки содержимого.
  final bool centerPrimary;

  /// Включает заливку поверхности основной области в широкой раскладке.
  final bool primarySurface;

  @override
  Widget build(BuildContext context) {
    final appearance = AppScreenLayoutTheme.of(context),
        localizations = FoundationLocalizations.of(context);
    final Widget? responsiveContent;
    if (appearance.desktop) {
      responsiveContent = Row(
        crossAxisAlignment: appearance.stretch,
        children: [
          Expanded(
            flex: appearance.primaryFlex,
            child: AppScreenTile(transparent: !primarySurface, child: primary),
          ),
          if (secondary != null || footer != null) ...[
            SizedBox(width: appearance.gap),
            Expanded(
              flex: appearance.secondaryFlex,
              child: AppScreenTile(
                child: Column(
                  crossAxisAlignment: appearance.stretch,
                  children: [
                    if (secondary != null)
                      Expanded(child: secondary!)
                    else
                      const Spacer(),
                    if (footer != null) ...[
                      SizedBox(height: appearance.gap),
                      footer!,
                    ],
                  ],
                ),
              ),
            ),
          ],
        ],
      );
    } else {
      responsiveContent = Column(
        crossAxisAlignment: appearance.stretch,
        children: [
          Expanded(
            child: centerPrimary
                ? Column(
                    crossAxisAlignment: appearance.stretch,
                    children: [
                      Expanded(child: primary),
                      if (secondary != null) ...[
                        SizedBox(height: appearance.gap),
                        secondary!,
                      ],
                    ],
                  )
                : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: appearance.stretch,
                      children: [
                        primary,
                        if (secondary != null) ...[
                          SizedBox(height: appearance.gap),
                          secondary!,
                        ],
                      ],
                    ),
                  ),
          ),
          if (footer != null) ...[SizedBox(height: appearance.gap), footer!],
        ],
      );
    }
    return Scaffold(
      backgroundColor: appearance.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: appearance.stretch,
          children: [
            if (appearance.desktop && brand)
              SizedBox(
                height: appearance.brandHeight,
                child: Padding(
                  padding: appearance.brandInset,
                  child: RichText(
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
                ),
              ),
            Expanded(
              child: Padding(
                padding: appearance.inset,
                child: Column(
                  crossAxisAlignment: appearance.stretch,
                  children: [
                    if (header != null) ...[
                      header!,
                      SizedBox(height: appearance.gap),
                    ],
                    Expanded(child: responsiveContent),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
