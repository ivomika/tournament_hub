/// Один вариант раскрываемого списка с типизированным значением.
class AppSelectOption<T extends Object> {
  /// Связывает значение с локализованной подписью варианта.
  const AppSelectOption({required this.value, required this.label});

  /// Значение, по которому список определяет и возвращает выбор.
  final T value;

  /// Локализованная подпись элемента, передаваемая вызывающим экраном.
  final String label;
}
