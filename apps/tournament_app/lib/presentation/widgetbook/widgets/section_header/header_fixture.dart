import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/widgets/section_header/app_section_header.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Поддерживаемые варианты заголовка секции с действием и их визуальное назначение.
enum HeaderSample {
  /// Обычный заголовок с действием возврата.
  back,

  /// Заголовок с длинным текстом для проверки размещения рядом с действием.
  long,

  /// Заголовок с подтверждением редактирования.
  save,

  /// Заголовок с действием открытия редактирования.
  edit,
}

/// Показывает воспроизводимое состояние заголовка секции с действием при заданных входных данных.
class HeaderFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец заголовка секции с действием для визуального сценария.
  const HeaderFixture({
    this.sample = HeaderSample.back,
    this.disabled = false,
    super.key,
  });

  /// Детерминированный вариант оформления, выбранный для предпросмотра.
  final HeaderSample sample;

  /// Блокирует действия элемента и включает неактивное оформление.
  final bool disabled;
  void _back() {}
  void _action() {}
  @override
  Widget build(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    return AppSectionHeader(
      title: switch (sample) {
        HeaderSample.back => localizations.headerNew,
        HeaderSample.long => localizations.headerLong,
        HeaderSample.save => localizations.headerEditing,
        HeaderSample.edit => localizations.headerProfile,
      },
      backLabel: localizations.headerBack,
      onBack: disabled ? null : _back,
      action: switch (sample) {
        HeaderSample.save => AppHeaderAction(
          kind: AppHeaderActionKind.save,
          label: localizations.headerSave,
          onPressed: disabled ? null : _action,
        ),
        HeaderSample.edit => AppHeaderAction(
          kind: AppHeaderActionKind.edit,
          label: localizations.headerEdit,
          onPressed: disabled ? null : _action,
        ),
        _ => null,
      },
    );
  }
}
