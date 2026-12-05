import 'package:tournament_app/presentation/design_system/components/qr_code/encoding/app_qr_matrix.dart';
import 'package:qr/qr.dart';
export 'package:tournament_app/presentation/design_system/components/qr_code/encoding/app_qr_matrix.dart';

/// Локально строит матрицу QR-кода по готовой строке. Адрес или код сессии передаёт вызывающая сторона.
abstract final class AppQrMatrixEncoder {
  /// Кодирует строку в UTF-8 и строит матрицу со средним уровнем коррекции ошибок. При переполнении QR-кода версии 40 бросает ArgumentError.
  static AppQrMatrix encode(String data) {
    try {
      final image = QrImage(
        QrCode(
          payload: QrPayload()
            ..addECI(QrEciValue.utf8)
            ..addString(data),
          errorCorrectLevel: QrErrorCorrectLevel.medium,
          minTypeNumber: 4,
        ),
      );
      return AppQrMatrix([
        for (var row = 0; row < image.moduleCount; row++)
          [
            for (var col = 0; col < image.moduleCount; col++)
              image.isDark(row, col),
          ],
      ]);
    } on InputTooLongException {
      throw ArgumentError("QR payload exceeds version40 capacity");
    }
  }
}
