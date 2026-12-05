import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_size.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar.dart';
import 'package:tournament_app/presentation/design_system/widgets/identity/app_identity_theme.dart';

/// Показывает аватар и подписи участника или персонажа в одной композиции.
class AppIdentity extends StatelessWidget {
  /// Принимает имя и инициалы. Тип и раскладка определяют оформление, если явная тема не передана.
  const AppIdentity({
    required this.primary,
    required this.initials,
    this.secondary,
    this.kind = AppIdentityKind.character,
    this.layout = AppIdentityLayout.inline,
    this.avatarForeground,
    this.theme,
    this.size,
    super.key,
  });

  /// Основное отображаемое имя или значение.
  final String primary;

  /// Инициалы для текстового аватара.
  final String initials;

  /// Дополнительное имя или поясняющая подпись. При null строка отсутствует.
  final String? secondary;

  /// Определяет, что представляет основная подпись: персонажа или участника.
  final AppIdentityKind kind;

  /// Определяет взаимное положение аватара и подписей.
  final AppIdentityLayout layout;

  /// Цвет инициалов. При null используется цвет темы аватара.
  final Color? avatarForeground;

  /// Явная тема для подмены стандартных значений из контекста. При null тема вычисляется из текущего контекста.
  final AppIdentityTheme? theme;

  /// Переопределение штатного размера аватара для текущей композиции.
  final AppAvatarSize? size;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: _buildLayout);
  Widget _buildLayout(BuildContext context, BoxConstraints constraints) {
    final theme =
        this.theme ??
        AppIdentityTheme.of(
          context,
          kind,
          layout,
          constraints.maxWidth,
          avatarSize: size,
        );
    return MergeSemantics(
      child: SizedBox(
        width: constraints.maxWidth,
        child: layout == AppIdentityLayout.inline
            ? Row(
                crossAxisAlignment: theme.center,
                children: [
                  AppAvatar(
                    initials: initials,
                    size: theme.size,
                    shape: theme.shape,
                    theme: theme.avatar,
                    foreground: avatarForeground,
                  ),
                  SizedBox(width: theme.gap),
                  if (theme.fillText)
                    Expanded(
                      child: _IdentityText(
                        primary: primary,
                        secondary: secondary,
                        theme: theme,
                      ),
                    )
                  else
                    Flexible(
                      child: IntrinsicWidth(
                        child: _IdentityText(
                          primary: primary,
                          secondary: secondary,
                          theme: theme,
                        ),
                      ),
                    ),
                ],
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: theme.leading,
                children: [
                  AppAvatar(
                    initials: initials,
                    size: theme.size,
                    shape: theme.shape,
                    theme: theme.avatar,
                    foreground: avatarForeground,
                  ),
                  SizedBox(height: theme.gap),
                  Text(
                    primary,
                    style: theme.primary,
                    textAlign: theme.textAlign,
                  ),
                  if (secondary != null) ...[
                    SizedBox(height: theme.textGap),
                    Text(
                      secondary!,
                      style: theme.secondary,
                      textAlign: theme.textAlign,
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}

class _IdentityText extends StatelessWidget {
  const _IdentityText({
    required this.primary,
    required this.secondary,
    required this.theme,
  });
  final String primary;
  final String? secondary;
  final AppIdentityTheme theme;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: theme.stretch,
    children: [
      _IdentityLine(text: primary, style: theme.primary, theme: theme),
      if (secondary != null) ...[
        SizedBox(height: theme.textGap),
        _IdentityLine(text: secondary!, style: theme.secondary, theme: theme),
      ],
    ],
  );
}

class _IdentityLine extends StatelessWidget {
  const _IdentityLine({
    required this.text,
    required this.style,
    required this.theme,
  });
  final String text;
  final TextStyle style;
  final AppIdentityTheme theme;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: theme.exactLineBoxes
        ? MediaQuery.textScalerOf(context).scale(style.fontSize!) *
              style.height!
        : null,
    child: Text(text, style: style, textAlign: theme.textAlign),
  );
}
