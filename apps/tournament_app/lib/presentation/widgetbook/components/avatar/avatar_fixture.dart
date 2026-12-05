import 'package:flutter/widgets.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_size.dart';

/// Одни presentation данные для Widgetbook, native golden и web сравнения.
class AvatarFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец аватара участника для визуального сценария.
  const AvatarFixture({
    required this.size,
    required this.shape,
    this.initials = 'И',
    this.foreground,
    super.key,
  });

  /// Размер элемента в логических пикселях либо вариант размера компонента.
  final AppAvatarSize size;

  /// Форма видимой поверхности и её границы.
  final AppAvatarShape shape;

  /// Инициалы для аватара, отображаемые при отсутствии изображения.
  final String initials;

  /// Цвет содержимого поверх поверхности элемента.
  final Color? foreground;
  @override
  Widget build(BuildContext context) => AppAvatar(
    initials: initials,
    size: size,
    shape: shape,
    foreground: foreground,
  );
}
