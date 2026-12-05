import 'package:flutter/material.dart';

/// Плотность, выравнивание и отступы табличных данных.
class AppTableMetrics extends ThemeExtension<AppTableMetrics> {
  /// Создаёт набор с явно переданными параметрами для установки в теме.
  const AppTableMetrics({
    required this.trailing,
    required this.verticalAlignment,
  });

  /// Отступ или выравнивание у замыкающего края строки таблицы.
  final TextAlign trailing;

  /// Выравнивание для содержимого вертикальной оси.
  final TableCellVerticalAlignment verticalAlignment;
  @override
  AppTableMetrics copyWith({
    TextAlign? trailing,
    TableCellVerticalAlignment? verticalAlignment,
  }) => AppTableMetrics(
    trailing: trailing ?? this.trailing,
    verticalAlignment: verticalAlignment ?? this.verticalAlignment,
  );
  @override
  AppTableMetrics lerp(
    covariant AppTableMetrics? other,
    double interpolationAmount,
  ) {
    if (other == null) return this;
    return AppTableMetrics(
      trailing: interpolationAmount < .5 ? trailing : other.trailing,
      verticalAlignment: interpolationAmount < .5
          ? verticalAlignment
          : other.verticalAlignment,
    );
  }
}
