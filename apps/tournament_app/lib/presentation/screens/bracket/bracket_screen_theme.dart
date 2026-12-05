import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/layouts/screen_layout/app_screen_layout_theme.dart';

/// Токены экрана турнирной сетки, разрешаемые один раз для заданного контекста.
class BracketScreenTheme extends AppScreenLayoutTheme {
  /// Фиксирует набор токенов экрана турнирной сетки для заданной конфигурации.
  BracketScreenTheme.of(super.context) : super.of();

  /// Привязывает элементы управления масштабом к нижнему правому краю.
  Alignment get bottomRight => Alignment(rightAlign.x, bottomAlign.y);
}
