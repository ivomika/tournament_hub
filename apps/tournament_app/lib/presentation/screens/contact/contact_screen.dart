import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/design_system/components/button/app_button.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';
import 'package:tournament_app/presentation/state/contact/contact_state.dart';
import 'package:tournament_app/presentation/screens/contact/contact_screen_theme.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_simple_form_layout.dart';
import 'package:tournament_app/presentation/design_system/widgets/section_header/app_section_header.dart';
import 'package:tournament_app/presentation/design_system/components/field/app_field.dart';
import 'package:tournament_app/presentation/design_system/components/notice/app_notice.dart';

/// Строит представление экрана связи с разработчиками из готовых данных и переданных действий.
class ContactScreen extends StatelessWidget {
  /// Связывает данные экрана связи с разработчиками с действиями, переданными владельцем экрана.
  const ContactScreen({
    required this.state,
    required this.messageController,
    required this.onBack,
    required this.onMessageChanged,
    required this.onSend,
    super.key,
  });

  /// Выбранный способ связи и сведения для отображения.
  final ContactScreenState state;

  /// Контроллер ввода черновика. Жизненным циклом владеет передавшая сторона.
  final TextEditingController messageController;

  /// Запрашивает возврат; переход выполняет вызывающая сторона.
  final VoidCallback? onBack;

  /// Передаёт команду отправить введённое сообщение.
  final VoidCallback? onSend;

  /// Получает новое содержимое черновика сообщения.
  final ValueChanged<String>? onMessageChanged;
  @override
  Widget build(BuildContext context) {
    final appearance = ContactScreenTheme.of(context),
        localizations = FoundationLocalizations.of(context);
    return AppSimpleFormLayout(
      header: AppSectionHeader(
        title: localizations.screenContact,
        backLabel: localizations.screenBack,
        onBack: onBack,
      ),
      intro: Column(
        mainAxisSize: appearance.min,
        crossAxisAlignment: appearance.start,
        children: [
          Text(localizations.screenIdea, style: appearance.heading),
          Text(localizations.screenTell, style: appearance.heading),
        ],
      ),
      form: Column(
        mainAxisSize: appearance.min,
        crossAxisAlignment: appearance.stretch,
        children: [
          AppField(
            label: localizations.screenMessage,
            controller: messageController,
            kind: AppFieldKind.multiline,
            onChanged: onMessageChanged,
          ),
          SizedBox(height: appearance.gap),
          AppNotice(text: state.notice),
        ],
      ),
      footer: AppButton(
        label: localizations.screenSend,
        glyph: AppGlyph.arrow,
        onPressed: onSend,
      ),
    );
  }
}
