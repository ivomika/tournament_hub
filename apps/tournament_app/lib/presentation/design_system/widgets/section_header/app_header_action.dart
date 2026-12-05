import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';

/// Сопоставляет смысл действия в заголовке пиктограмме дизайн-системы.
enum AppHeaderActionKind {
  /// Подтверждает сохранение изменений.
  save(AppGlyph.check),

  /// Открывает режим редактирования.
  edit(AppGlyph.edit),

  /// Добавляет новый элемент в текущий список.
  add(AppGlyph.plus),

  /// Открывает возможность подключения по QR-коду.
  share(AppGlyph.qr);

  const AppHeaderActionKind(this.glyph);

  /// Пиктограмма, закреплённая за назначением действия.
  final AppGlyph glyph;
}

/// Описание действия заголовка с пиктограммой и подписью доступности.
class AppHeaderAction {
  /// Связывает назначение действия с локализованной подписью и необязательным обработчиком.
  const AppHeaderAction({
    required this.kind,
    required this.label,
    required this.onPressed,
  });

  /// Назначение действия, по которому выбирается пиктограмма.
  final AppHeaderActionKind kind;

  /// Локализованное название действия для доступности.
  final String label;

  /// Выполняет действие заголовка. При null кнопка недоступна.
  final VoidCallback? onPressed;
}
