import 'package:flutter/widgets.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/components/avatar/app_avatar_size.dart';
import 'package:tournament_app/presentation/widgetbook/components/avatar/avatar_preview.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final avatar40UseCase = WidgetbookUseCase(
  name: '40 px',
  builder: Avatar40UseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние аватара участника.
abstract final class Avatar40UseCase {
  /// Создаёт экземпляр аватара участника для предпросмотра.
  static Widget build(BuildContext context) =>
      const AvatarPreview(size: AppAvatarSize.small);
}
