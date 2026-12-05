part of 'package:tournament_app/presentation/widgetbook/layouts/adaptive_grid/default/default_use_case.dart';

/// Показывает воспроизводимое состояние адаптивной раскладки сетки при заданных входных данных.
class AdaptiveGridFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец адаптивной раскладки сетки для визуального сценария.
  const AdaptiveGridFixture({super.key});

  /// Оставляет кнопку активной в примере без побочных эффектов при нажатии.
  static void action() {}
  @override
  Widget build(BuildContext context) => AppAdaptiveGrid(
    columns:
        MediaQuery.sizeOf(context).width >
            Theme.of(context).extension<AppResponsive>()!.mobileToDesktopWidth
        ? Theme.of(context).extension<AppScreenMetrics>()!.gridColumns
        : Theme.of(context).extension<AppScreenMetrics>()!.stackColumns,
    children: [
      AppRosterRow(name: 'Иван', initials: 'И', onRemove: action),
      AppRosterRow(name: 'Алексей', initials: 'А', onRemove: action),
    ],
  );
}
