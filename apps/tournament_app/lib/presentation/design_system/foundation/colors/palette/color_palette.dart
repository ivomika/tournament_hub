import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/foundation/colors/palette/palette_theme.dart';

/// Создаёт образец, связывающий цвет и отображаемые подписи каталога.
typedef ColorSample = ({String label, Color value});

/// Каталог образцов, визуально показывающий цветовые роли темы.
class ColorPalette extends StatelessWidget {
  /// Создаёт элемент с переданными настройками отображения.
  const ColorPalette({
    required this.title,
    required this.description,
    required this.samples,
    super.key,
  });

  /// Заголовок блока, используемый для его визуальной идентификации.
  final String title;

  /// Пояснение о назначении образца, показанное рядом с ним.
  final String description;

  /// Упорядоченные образцы, которые каталог выводит без преобразования.
  final List<ColorSample> samples;

  // Внешнее представление цвета, а не строковый discriminator состояния.
  String _hex(Color color) =>
      '#${color.toARGB32().toRadixString(16).substring(2).toUpperCase()}';

  @override
  Widget build(BuildContext context) {
    final theme = PaletteTheme.of(context);
    final layout = theme.layout;
    return ColoredBox(
      color: theme.colors.background,
      child: SingleChildScrollView(
        padding: layout.pagePadding,
        child: Column(
          crossAxisAlignment: layout.textAlignment,
          children: [
            Text(title, style: theme.heading),
            SizedBox(height: layout.smallGap),
            Text(description, style: theme.description),
            SizedBox(height: layout.sectionGap),
            Wrap(
              spacing: layout.gap,
              runSpacing: layout.gap,
              children: [
                for (final sample in samples)
                  SizedBox(
                    width: layout.tileWidth,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: layout.colorTileHeight,
                      ),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.colors.surface,
                          borderRadius: layout.cornerRadius,
                          border: Border.all(
                            color: theme.colors.border,
                            width: layout.borderWidth,
                          ),
                        ),
                        child: Padding(
                          padding: layout.tilePadding,
                          child: Row(
                            children: [
                              SizedBox(
                                width: layout.swatchSize,
                                height: layout.swatchSize,
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: sample.value,
                                    borderRadius: layout.swatchRadius,
                                    border: Border.all(
                                      color: theme.colors.border,
                                      width: layout.borderWidth,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: layout.gap),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: layout.centered,
                                  crossAxisAlignment: layout.textAlignment,
                                  children: [
                                    Text(sample.label, style: theme.tokenLabel),
                                    SizedBox(height: layout.smallGap),
                                    Text(
                                      _hex(sample.value),
                                      style: theme.tokenValue,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
