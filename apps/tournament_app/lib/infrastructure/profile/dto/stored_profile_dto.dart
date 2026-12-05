import 'dart:convert';

/// Транспортная запись локального профиля в формате хранилища v1.
final class StoredProfileDto {
  /// Формирует запись для сохранения. В текущей схеме используется UUID v4.
  const StoredProfileDto({required this.identifier, this.name});

  static const _version = 1;
  static final _identifierFormat = RegExp(
    r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
    caseSensitive: false,
  );

  /// Декодирует запись v1 и проверяет обязательный ID и тип имени.
  /// Бросает [FormatException] при неизвестной схеме или повреждённых полях.
  factory StoredProfileDto.decode(String payload) {
    final Object? decoded = jsonDecode(payload);
    if (decoded
        case final Map<String, Object?> fields &&
            {'version': _version, 'id': final String identifier}) {
      final name = fields['name'];
      if (!_identifierFormat.hasMatch(identifier) ||
          (name != null && name is! String)) {
        throw const FormatException('Invalid local profile fields');
      }
      return StoredProfileDto(identifier: identifier, name: name as String?);
    }
    throw const FormatException('Unsupported local profile record');
  }

  /// Строковое представление идентификатора с сохранением регистра.
  final String identifier;

  /// Имя в сохранённой записи. Может отсутствовать, быть пустым или содержать пробелы по краям.
  final String? name;

  /// Записывает JSON v1 с полями version, id и name, включая null для отсутствующего имени.
  String encode() =>
      jsonEncode({'version': _version, 'id': identifier, 'name': name});
}
