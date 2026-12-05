import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/notice/app_notice.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Показывает воспроизводимое состояние информационного сообщения при заданных входных данных.
class NoticeFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец информационного сообщения для визуального сценария.
  const NoticeFixture({
    this.kind = AppNoticeKind.information,
    this.long = false,
    super.key,
  });

  /// Вариант представления, от которого зависят оформление и доступные действия.
  final AppNoticeKind kind;

  /// Подставляет длинный текст сообщения для проверки переноса строк.
  final bool long;
  String _resolveText(FoundationLocalizations localizations) {
    if (kind != AppNoticeKind.information) return localizations.noticeError;
    if (long) return localizations.noticeInfoLong;
    return localizations.noticeInfo;
  }

  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    return AppNotice(kind: kind, text: _resolveText(localizations));
  }
}
