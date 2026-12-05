import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_size.dart';
import 'package:tournament_app/presentation/widgetbook/components/avatar/avatar_preview.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final avatar96UseCase = WidgetbookUseCase(
  name: '96 px',
  builder: Avatar96UseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние аватара участника.
abstract final class Avatar96UseCase {
  /// Создаёт экземпляр аватара участника для предпросмотра.
  static Widget build(BuildContext context) =>
      const AvatarPreview(size: AppAvatarSize.profile);
}
