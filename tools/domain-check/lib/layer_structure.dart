import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';

abstract final class LayerStructure {
  static const _domainTypes = {
    'models',
    'entity',
    'use_cases',
    'ports',
    'exceptions',
  };
  static const _infraTypes = {
    'adapters',
    'client',
    'dto',
    'mapper',
    'formatters',
    'contract',
    'exceptions',
  };

  static List<String> inspect(Map<String, String> sources, String packageName) {
    final findings = <String>[];
    final graph = <String, Set<String>>{};
    for (final entry in sources.entries) {
      final path = entry.key.split('/');
      if (path.first != 'lib' || path.length < 3) continue;
      final layer = path[1];
      final unit = parseString(content: entry.value, throwIfDiagnostics: false);
      void report(String rule, String message, [int offset = 0]) {
        findings.add(
          '${entry.key}:${unit.lineInfo.getLocation(offset).lineNumber} $rule: $message',
        );
      }

      final barrel =
          path.length == 3 &&
          path.last == '$layer.dart' &&
          unit.unit.declarations.isEmpty &&
          unit.unit.directives.isNotEmpty &&
          unit.unit.directives.every((item) => item is ExportDirective);
      if (!barrel && !_validPath(path)) {
        report('R-003.i', 'Файл вне разрешённой структуры $layer');
      }
      final classes = unit.unit.declarations
          .whereType<ClassDeclaration>()
          .toList();
      final publicClasses = classes
          .where((item) => !item.namePart.typeName.lexeme.startsWith('_'))
          .toList();
      if (publicClasses.length > 1 && !_sealedFamily(publicClasses, classes)) {
        report(
          'R-001',
          'Несколько публичных классов вне одной sealed-иерархии',
        );
      }
      for (final item in classes) {
        final name = item.namePart.typeName.lexeme;
        if (layer == 'presentation' &&
            name.endsWith('State') &&
            item.sealedKeyword == null &&
            !_inheritsState(item, classes, {})) {
          report(
            'R-003.i',
            'Корневой класс состояния $name должен быть sealed',
            item.offset,
          );
        }
        if (name.endsWith('Controller') && layer != 'presentation') {
          report(
            'R-003.i',
            'Суффикс Controller разрешён только в presentation',
            item.offset,
          );
        }
        if (name.endsWith('Port') &&
            (layer != 'domain' ||
                path.length < 5 ||
                path[3] != 'ports' ||
                item.abstractKeyword == null ||
                item.interfaceKeyword == null)) {
          report(
            'R-003.i',
            'Суффикс Port зарезервирован для abstract interface в domain/…/ports',
            item.offset,
          );
        }
        if (item.implementsClause?.interfaces.any(
                  (type) => type.name.lexeme.endsWith('Port'),
                ) ==
                true &&
            !name.endsWith('Adapter')) {
          report(
            'R-003.i',
            'Реализация Port должна иметь суффикс Adapter',
            item.offset,
          );
        }
      }

      for (final directive
          in unit.unit.directives.whereType<UriBasedDirective>()) {
        final targets = [
          directive.uri.stringValue,
          ...switch (directive) {
            ImportDirective() => directive.configurations.map(
              (item) => item.uri.stringValue,
            ),
            ExportDirective() => directive.configurations.map(
              (item) => item.uri.stringValue,
            ),
            _ => const <String?>[],
          },
        ];
        final prefix = 'package:$packageName/domain/';
        for (final uri in targets.whereType<String>().where(
          (value) => value.startsWith(prefix),
        )) {
          final target = uri.substring(prefix.length);
          if (layer != 'domain' && target != 'domain.dart') {
            report(
              'R-003.e',
              'Межслойный доступ к domain только через domain.dart: $uri',
              directive.offset,
            );
          }
          if (layer != 'domain' || barrel) continue;
          if (target == 'domain.dart') {
            report(
              'R-003.e',
              'Внутренний импорт domain barrel запрещён',
              directive.offset,
            );
          }
          if (path.length < 5 || !target.contains('/')) continue;
          final from = path[2];
          final to = target.split('/').first;
          if (from == 'base' && to != 'base') {
            report(
              'R-003.i',
              'domain/base зависит от блока $to',
              directive.offset,
            );
          }
          if (from != to) graph.putIfAbsent(from, () => {}).add(to);
        }
      }
    }
    bool reaches(String current, String target, Set<String> visited) {
      if (current == target) return true;
      if (!visited.add(current)) return false;
      return (graph[current] ?? const <String>{}).any(
        (next) => reaches(next, target, visited),
      );
    }

    for (final entry in graph.entries) {
      for (final target in entry.value) {
        if (reaches(target, entry.key, {})) {
          findings.add(
            'lib/domain/${entry.key}:1 R-003.i: Циклическая зависимость через $target',
          );
        }
      }
    }
    return findings;
  }

  static bool _inheritsState(
    ClassDeclaration declaration,
    List<ClassDeclaration> classes,
    Set<String> visited,
  ) {
    if (!visited.add(declaration.namePart.typeName.lexeme)) return false;
    final parents = [
      declaration.extendsClause?.superclass,
      ...?declaration.implementsClause?.interfaces,
    ].whereType<NamedType>();
    for (final parent in parents) {
      final name = parent.name.lexeme;
      // Flutter State<T> is a widget lifecycle class.
      if (name == 'State' && parent.typeArguments != null) return true;
      for (final candidate in classes) {
        if (candidate.namePart.typeName.lexeme != name) continue;
        if (candidate.sealedKeyword != null && name.endsWith('State')) {
          return true;
        }
        if (_inheritsState(candidate, classes, visited)) return true;
      }
    }
    return false;
  }

  static bool _validPath(List<String> path) {
    if (path.length < 4) return false;
    return switch (path[1]) {
      'app' =>
        path.length >= 5 &&
            {
              'bootstrap',
              'navigation',
              'composition',
              'config',
            }.contains(path[2]),
      'domain' => path.length >= 5 && _domainTypes.contains(path[3]),
      'infrastructure' =>
        path[2] == 'base'
            ? path.length >= 6 && _infraTypes.contains(path[4])
            : path.length >= 5 && _infraTypes.contains(path[3]),
      'platform' =>
        path.length >= 5 && {'contract', 'channels'}.contains(path[3]),
      'presentation' => switch (path[2]) {
        'controller' || 'state' || 'screens' => path.length >= 5,
        'design_system' =>
          path.length >= 5 &&
              {
                'foundation',
                'components',
                'widgets',
                'layouts',
              }.contains(path[3]),
        'navigation' || 'l10n' || 'widgetbook' => true,
        _ => false,
      },
      _ => true,
    };
  }

  static bool _sealedFamily(
    List<ClassDeclaration> publicClasses,
    List<ClassDeclaration> classes,
  ) {
    final roots = publicClasses
        .where((item) => item.sealedKeyword != null)
        .toList();
    if (roots.length != 1) return false;
    final members = {roots.single.namePart.typeName.lexeme};
    int previous;
    do {
      previous = members.length;
      for (final item in classes) {
        final parents = [
          item.extendsClause?.superclass,
          ...?item.implementsClause?.interfaces,
        ];
        if (parents.any((type) => members.contains(type?.name.lexeme))) {
          members.add(item.namePart.typeName.lexeme);
        }
      }
    } while (members.length != previous);
    return publicClasses.every(
      (item) => members.contains(item.namePart.typeName.lexeme),
    );
  }
}
