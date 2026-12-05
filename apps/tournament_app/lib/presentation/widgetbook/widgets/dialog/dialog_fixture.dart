import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/dialog/app_dialog.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Показывает воспроизводимое состояние диалога подтверждения при заданных входных данных.
class DialogFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец диалога подтверждения для визуального сценария.
  const DialogFixture({
    this.disabled = false,
    this.cancelFocus,
    this.onConfirm,
    this.onCancel,
    super.key,
  });

  /// Блокирует действия элемента и включает неактивное оформление.
  final bool disabled;

  /// Внешний узел клавиатурного фокуса для управления выбранным действием.
  final FocusNode? cancelFocus;

  /// Передаёт подтверждение после действия пользователя.
  final VoidCallback? onConfirm;

  /// Отменяет текущий пользовательский шаг.
  final VoidCallback? onCancel;
  void _confirm() {}
  void _cancel() {}
  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    return AppDialog(
      title: localizations.dialogTitle,
      content: localizations.dialogContent,
      confirmLabel: localizations.dialogConfirm,
      cancelLabel: localizations.dialogCancel,
      onConfirm: disabled ? null : onConfirm ?? _confirm,
      onCancel: onCancel ?? _cancel,
      cancelFocus: cancelFocus,
    );
  }
}
