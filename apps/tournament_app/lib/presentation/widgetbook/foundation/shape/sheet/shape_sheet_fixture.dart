part of 'package:tournament_app/presentation/widgetbook/foundation/shape/sheet/sheet_use_case.dart';

/// Показывает воспроизводимое состояние форм поверхностей при заданных входных данных.
class ShapeSheetFixture extends StatelessWidget {
  /// Задаёт обычную или большую форму нижнего листа для визуального сравнения.
  const ShapeSheetFixture({this.large = false, super.key});

  /// Выбирает радиус большого нижнего листа. По умолчанию используется обычный лист.
  final bool large;
  @override
  Widget build(BuildContext context) => AppSurface(
    shape: large ? AppSurfaceShape.largeSheet : AppSurfaceShape.sheet,
    child: Text(
      FoundationLocalizations.of(context).surfaceSample,
      style: AppTextStyles(Theme.of(context)).caption,
    ),
  );
}
