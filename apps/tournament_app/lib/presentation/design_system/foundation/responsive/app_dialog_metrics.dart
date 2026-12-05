import 'package:flutter/material.dart';

/// Размеры диалога и оформление его заголовка и сообщения.
class AppDialogMetrics extends ThemeExtension<AppDialogMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppDialogMetrics({
    required this.desktopInset,
    required this.maxWidth,
    required this.mobileTitleLine,
    required this.desktopTitleLine,
    required this.desktopTitleSize,
  });

  /// Ограничивающий отступ для широкого режима.
  final double desktopInset;

  /// Ширина верхней границы в логических пикселях.
  final double maxWidth;

  /// Множитель высоты строки для заголовка в мобильной раскладке.
  final double mobileTitleLine;

  /// Множитель высоты строки для заголовка в широкой раскладке.
  final double desktopTitleLine;

  /// Размер заголовка в широкой раскладке для компоновки и отображения.
  final double desktopTitleSize;
  @override
  AppDialogMetrics copyWith({
    double? desktopInset,
    double? maxWidth,
    double? mobileTitleLine,
    double? desktopTitleLine,
    double? desktopTitleSize,
  }) => AppDialogMetrics(
    desktopInset: desktopInset ?? this.desktopInset,
    maxWidth: maxWidth ?? this.maxWidth,
    mobileTitleLine: mobileTitleLine ?? this.mobileTitleLine,
    desktopTitleLine: desktopTitleLine ?? this.desktopTitleLine,
    desktopTitleSize: desktopTitleSize ?? this.desktopTitleSize,
  );
  @override
  AppDialogMetrics lerp(
    covariant AppDialogMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppDialogMetrics(
      desktopInset:
          desktopInset +
          (other.desktopInset - desktopInset) * interpolationAmount,
      maxWidth: maxWidth + (other.maxWidth - maxWidth) * interpolationAmount,
      mobileTitleLine:
          mobileTitleLine +
          (other.mobileTitleLine - mobileTitleLine) * interpolationAmount,
      desktopTitleLine:
          desktopTitleLine +
          (other.desktopTitleLine - desktopTitleLine) * interpolationAmount,
      desktopTitleSize:
          desktopTitleSize +
          (other.desktopTitleSize - desktopTitleSize) * interpolationAmount,
    );
  }
}
