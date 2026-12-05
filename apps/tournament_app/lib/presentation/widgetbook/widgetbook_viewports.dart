part of 'package:tournament_app/presentation/widgetbook/widgetbook_app.dart';

/// Размеры среды preview, общие с comparison; не токены layout продукта.
abstract final class WidgetbookViewports {
  /// Выбор свободного окна и фиксированных размеров mobile и desktop в панели Widgetbook.
  static final values = <ViewportData>[
    Viewports.none,
    for (final viewport in VisualViewport.values)
      ViewportData(
        name: viewport == VisualViewport.mobile
            ? 'Mobile 390 × 844'
            : 'Desktop 1440 × 900',
        width: viewport.size.width,
        height: viewport.size.height,
        pixelRatio: 1,
        platform: viewport == VisualViewport.mobile
            ? TargetPlatform.android
            : TargetPlatform.macOS,
      ),
  ];
}
