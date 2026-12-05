import 'package:flutter/material.dart';

/// Базовые значения геометрии QR-кода, из которых собираются токены темы.
abstract final class QrPrimitives {
  /// Размер области мобильного режима в логических пикселях.
  static const mobileExtent = 288.0;

  /// Размер области широкого режима в логических пикселях.
  static const desktopExtent = 320.0;

  /// Отношение ширины к высоте, сохраняемое при изменении размера.
  static const aspectRatio = 1.0;

  /// Множитель высоты строки для кода сессии.
  static const codeLine = 1.2;

  /// Правило укладки изображения QR-кода в доступную область.
  static const codeFit = BoxFit.scaleDown;

  /// Правило смешивания рисуемого слоя с уже отрисованными пикселями.
  static const blendMode = BlendMode.srcIn;

  /// Радиус скругления для модуля QR-кода.
  static const moduleRadius = .32;

  /// Радиус скругления для внешнего контура маркера QR-кода.
  static const finderOuterRadius = 1.0;

  /// Радиус скругления для промежутка внутри маркера QR-кода.
  static const finderGapRadius = .65;

  /// Радиус скругления для центральной части маркера QR-кода.
  static const finderCenterRadius = .5;

  /// Свободная область вокруг QR-кода, необходимая для отделения его от фона.
  static const quietZone = 4.0;
}
