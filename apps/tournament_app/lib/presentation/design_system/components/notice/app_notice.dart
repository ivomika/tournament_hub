import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/notice/app_notice_theme.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon.dart';
export 'package:tournament_app/presentation/design_system/components/notice/app_notice_theme.dart'
    show AppNoticeKind;

/// Показывает локализованное уведомление с визуальным признаком его важности.
class AppNotice extends StatelessWidget {
  /// Создаёт сообщение выбранного вида из подготовленного локализованного текста.
  const AppNotice({
    required this.text,
    this.kind = AppNoticeKind.information,
    this.liveRegion = false,
    super.key,
  });

  /// Готовый локализованный текст уведомления.
  final String text;

  /// Тип сообщения, который определяет акцент и иконку.
  final AppNoticeKind kind;

  /// При true обозначает сообщение как обновляемое для программы чтения с экрана.
  final bool liveRegion;
  @override
  Widget build(BuildContext context) {
    final appearance = AppNoticeTheme.of(context, kind);
    return Semantics(
      liveRegion: liveRegion,
      child: Row(
        crossAxisAlignment: appearance.start,
        children: [
          AppIcon(appearance.glyph, color: appearance.color),
          SizedBox(width: appearance.gap),
          Flexible(child: Text(text, style: appearance.style)),
        ],
      ),
    );
  }
}
