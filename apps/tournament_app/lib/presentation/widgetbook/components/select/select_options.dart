part of 'package:tournament_app/presentation/widgetbook/components/select/select_fixture.dart';

/// Подготавливает варианты выбора из списка для предпросмотра и визуальных проверок.
abstract final class SelectOptions {
  /// Собирает токены выбора из списка из активной темы и параметров окружения.
  static List<AppSelectOption<SelectValue>> of(BuildContext context) {
    final localizations = FoundationLocalizations.of(context);
    return [
      AppSelectOption(value: SelectValue.dark, label: localizations.selectDark),
      AppSelectOption(
        value: SelectValue.light,
        label: localizations.selectLight,
      ),
      AppSelectOption(
        value: SelectValue.system,
        label: localizations.selectSystem,
      ),
    ];
  }
}
