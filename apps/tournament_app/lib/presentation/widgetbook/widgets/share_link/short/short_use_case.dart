import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/widgetbook/widgets/share_link/share_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final shareShortUseCase = WidgetbookUseCase(
  name: 'short',
  builder: ShareShortUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние ссылки для предоставления доступа.
abstract final class ShareShortUseCase {
  /// Создаёт экземпляр ссылки для предоставления доступа для предпросмотра.
  static Widget build(BuildContext context) => const ShareFixture();
}
