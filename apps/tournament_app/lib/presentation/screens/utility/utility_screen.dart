import 'package:tournament_app/presentation/design_system/foundation/icons/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_centered_screen.dart';
import 'package:tournament_app/presentation/design_system/widgets/section_header/app_section_header.dart';
import 'package:tournament_app/presentation/design_system/components/button/app_button.dart';
import 'package:tournament_app/presentation/design_system/foundation/icons/app_glyph.dart';
import 'package:tournament_app/presentation/state/utility/utility_state.dart';
import 'package:tournament_app/presentation/screens/utility/utility_screen_theme.dart';
import 'package:tournament_app/presentation/design_system/components/progress_indicator/app_progress_indicator.dart';

/// Строит представление экрана ожидания или ошибки из готовых данных и переданных действий.
class UtilityScreen extends StatelessWidget {
  /// Связывает данные экрана ожидания или ошибки с действиями, переданными владельцем экрана.
  const UtilityScreen({
    required this.state,
    required this.onBack,
    required this.onRetry,
    super.key,
  });

  /// Заголовок, сообщение и значимые действия вспомогательного состояния.
  final UtilityScreenState state;

  /// Запрашивает возврат; переход выполняет вызывающая сторона.
  final VoidCallback? onBack;

  /// Запускает повтор текущего действия после сбоя.
  final VoidCallback? onRetry;
  @override
  Widget build(BuildContext context) {
    final appearance = UtilityScreenTheme.of(context),
        localizations = FoundationLocalizations.of(context);
    final failed = state.phase == UtilityPhase.error;
    return AppCenteredScreen(
      stretchContent: true,
      header: AppSectionHeader(
        title: state.title ?? localizations.screenLoading,
        backLabel: localizations.screenBack,
        onBack: onBack,
      ),
      footer: failed
          ? AppButton(
              label: localizations.screenRetry,
              onPressed: onRetry,
              glyph: AppGlyph.arrow,
            )
          : null,
      child: Column(
        mainAxisSize: appearance.min,
        crossAxisAlignment: appearance.start,
        mainAxisAlignment: appearance.centerMain,
        children: [
          if (failed) ...[
            AppIcon(AppGlyph.alert, color: appearance.error),
            SizedBox(height: appearance.gap),
          ],
          if (!failed) ...[
            AppProgressIndicator(
              semanticLabel: state.progressLabel ?? localizations.screenLoading,
            ),
            SizedBox(height: appearance.gap),
          ],
          Text(
            state.heading ??
                (failed
                    ? localizations.screenLoadErrorHero
                    : localizations.screenLoadingHero),
            style: appearance.heading,
          ),
          if (state.accent?.isNotEmpty ?? true)
            Text(
              state.accent ??
                  (failed
                      ? localizations.screenLoadErrorAccent
                      : localizations.screenLoadingAccent),
              style: appearance.heading,
            ),
          SizedBox(height: appearance.gap),
          Text(
            state.note ??
                (failed
                    ? localizations.screenRetryNote
                    : localizations.screenLoadingNote),
            style: appearance.caption,
          ),
        ],
      ),
    );
  }
}
