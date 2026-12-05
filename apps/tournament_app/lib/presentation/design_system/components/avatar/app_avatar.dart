import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_size.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_theme.dart';

/// Размер и форма — варианты; инициалы и цвет — presentation данные.
class AppAvatar extends StatelessWidget {
  /// Создаёт аватар из готовых инициалов с выбранной формой и размером.
  const AppAvatar({
    required this.initials,
    this.size = AppAvatarSize.large,
    this.shape = AppAvatarShape.tile,
    this.foreground,
    this.theme,
    this.semanticsLabel,
    super.key,
  });

  /// Готовое оформление аватара. Если не передано, вычисляется из текущей темы, размера и формы.
  final AppAvatarTheme? theme;

  /// Подготовленные инициалы, которые компонент показывает без преобразования имени.
  final String initials;

  /// Выбирает сторону аватара, размер букв и скругление плитки.
  final AppAvatarSize size;

  /// Выбирает плитку или круг и цвет инициалов по умолчанию.
  final AppAvatarShape shape;

  /// Переопределение цвета инициалов. При null используется цвет темы аватара.
  final Color? foreground;

  /// Локализованное описание аватара для экранного диктора.
  /// При отсутствии метки аватар не озвучивает инициалы самостоятельно.
  final String? semanticsLabel;
  @override
  Widget build(BuildContext context) {
    final recipe = theme ?? AppAvatarTheme.of(context, size, shape);
    return Semantics(
      label: semanticsLabel,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: recipe.extent,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: recipe.background,
            shape: shape == AppAvatarShape.round
                ? BoxShape.circle
                : BoxShape.rectangle,
            borderRadius: shape == AppAvatarShape.tile
                ? recipe.tileRadius
                : null,
          ),
          child: Align(
            alignment: recipe.contentAlignment,
            child: Text(
              initials,
              softWrap: false,
              style: recipe.typography.copyWith(
                color: foreground ?? recipe.foreground,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
