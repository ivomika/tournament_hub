import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:tournament_app/presentation/design_system/components/notice/app_notice.dart';
import 'package:tournament_app/presentation/widgetbook/components/notice/notice_fixture.dart';

/// Сценарий Widgetbook, создающий фиксированное состояние для каталога.
final noticeInlineErrorUseCase = WidgetbookUseCase(
  name: 'inline_error',
  builder: NoticeInlineErrorUseCase.build,
);

/// Регистрирует в Widgetbook отдельное демонстрационное состояние информационного сообщения.
abstract final class NoticeInlineErrorUseCase {
  /// Создаёт экземпляр информационного сообщения для предпросмотра.
  static Widget build(BuildContext context) =>
      const NoticeFixture(kind: AppNoticeKind.inlineError);
}
