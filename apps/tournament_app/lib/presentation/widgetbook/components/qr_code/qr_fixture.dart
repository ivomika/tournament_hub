import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/design_system/components/qr_code/app_qr_code.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Показывает воспроизводимое состояние показа QR-кода при заданных входных данных.
class QrFixture extends StatelessWidget {
  /// Создаёт воспроизводимый образец показа QR-кода для визуального сценария.
  const QrFixture({
    this.withCode = true,
    this.data = 'http://host.local/spectator',
    super.key,
  });

  /// Строка, которую компонент кодирует в QR.
  final String data;

  /// Показывает под QR отдельный демонстрационный код сессии.
  final bool withCode;
  @override
  Widget build(BuildContext context) => AppQrCode(
    data: data,
    semanticLabel: FoundationLocalizations.of(context).qrDescription,
    code: withCode ? '4827 1930 615' : null,
  );
}
