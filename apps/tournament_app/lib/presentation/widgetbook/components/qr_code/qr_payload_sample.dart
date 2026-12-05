/// Тестовые адреса для предпросмотра QR. Они не используются для подключения к приложению.
enum QrPayloadSample {
  /// Короткий адрес spectator страницы для базовой плотности QR.
  shortLink('http://host.local/spectator'),

  /// Длинный адрес сессии для проверки более плотной QR-матрицы.
  longLink(
    'https://example.test/spectator/tournament-with-a-long-session-address?session=48271930615&token=abcdefghijklmnopqrstuvwxyz0123456789',
  ),

  /// Адрес с символами Unicode для проверки кодирования таких данных.
  unicodeLink('https://example.test/турнир?имя=Иван');

  /// Создаёт воспроизводимый образец показа QR-кода для визуального сценария.
  const QrPayloadSample(this.data);

  /// Демонстрационный адрес, который кодируется в QR без преобразований.
  final String data;
}
