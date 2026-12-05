import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/spacing/app_spacing.dart';
import 'package:tournament_app/presentation/design_system/foundation/responsive/app_control_metrics.dart';

/// Оставляет отдельному компоненту свободные ограничения в пределах размера окна.
/// Предпросмотр экранов использует отдельную обвязку с полноразмерной раскладкой.
class ComponentPreview extends StatelessWidget {
  /// Размещает отдельный компонент в начале окна с необязательным внешним отступом.
  const ComponentPreview({required this.child, this.padded = false, super.key});

  /// Содержимое, которое компонент размещает внутри своих границ.
  final Widget child;

  /// Добавляет отступ из темы вокруг демонстрируемого компонента.
  final bool padded;
  @override
  Widget build(BuildContext context) => Align(
    alignment: Theme.of(context).extension<AppControlMetrics>()!.topLeft,
    child: Padding(
      padding: EdgeInsets.all(
        padded
            ? Theme.of(context).extension<AppSpacing>()!.space16
            : Theme.of(context).extension<AppSpacing>()!.space0,
      ),
      child: child,
    ),
  );
}
