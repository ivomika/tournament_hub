import 'package:flutter/material.dart';
import 'package:tournament_app/presentation/l10n/generated/foundation_localizations.dart';

/// Показывает ожидающее или ошибочное состояние в оформлении текущей темы.
class PlaceholderScreen extends StatelessWidget {
  /// Связывает данные пустой заготовки экрана с действиями, переданными владельцем экрана.
  const PlaceholderScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Center(
      child: Text(FoundationLocalizations.of(context).placeholderGreeting),
    ),
  );
}
