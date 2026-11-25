import 'package:analyzer/dart/analysis/analysis_context_collection.dart';
import 'package:analyzer/dart/analysis/results.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/visitor.dart';
import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:analyzer/file_system/physical_file_system.dart';

abstract final class StateTypeBoundaries {
  static Future<List<String>> inspect(
    String projectRoot,
    Iterable<String> relativePaths,
  ) async {
    final paths = PhysicalResourceProvider.INSTANCE.pathContext;
    final root = paths.normalize(paths.absolute(projectRoot));
    final presentation = paths.join(root, 'lib', 'presentation');
    final collection = AnalysisContextCollection(includedPaths: [root]);
    final findings = <String>[];
    try {
      for (final relative in relativePaths) {
        final path = paths.joinAll([root, ...relative.split('/')]);
        final session = collection.contextFor(path).currentSession;
        final result = await session.getResolvedUnit(path);
        if (result is! ResolvedUnitResult) {
          throw StateError('Не удалось разрешить типы Dart: $relative');
        }
        result.unit.accept(
          _StateTypeVisitor((source) => paths.isWithin(presentation, source), (
            node,
            operation,
          ) {
            final line = result.lineInfo.getLocation(node.offset).lineNumber;
            findings.add(
              '$relative:$line R-003.i: $operation для presentation State. '
              'Используйте поля контракта состояния.',
            );
          }),
        );
      }
      return findings;
    } finally {
      await collection.dispose();
    }
  }
}

final class _StateTypeVisitor extends RecursiveAstVisitor<void> {
  _StateTypeVisitor(this._inPresentation, this._report);

  final bool Function(String) _inPresentation;
  final void Function(AstNode, String) _report;

  bool _isState(DartType? type) {
    if (type is TypeParameterType) return _isState(type.bound);
    if (type is! InterfaceType) return false;
    final hierarchy = [type, ...type.allSupertypes];
    // The framework's State<T> is a widget lifecycle, not a UI snapshot.
    if (hierarchy.any(
      (item) =>
          item.element.name == 'State' &&
          item.element.library.uri.toString().startsWith('package:flutter/'),
    )) {
      return false;
    }
    return hierarchy.any((item) {
      final element = item.element;
      return element is ClassElement &&
          element.name?.endsWith('State') == true &&
          _inPresentation(element.library.firstFragment.source.fullName);
    });
  }

  void _check(
    AstNode node,
    String operation,
    DartType? source, [
    DartType? target,
  ]) {
    if (_isState(source) || _isState(target)) _report(node, operation);
  }

  @override
  void visitAsExpression(AsExpression node) {
    _check(node, 'Приведение as', node.expression.staticType, node.type.type);
    super.visitAsExpression(node);
  }

  @override
  void visitIsExpression(IsExpression node) {
    _check(node, 'Проверка is/is!', node.expression.staticType, node.type.type);
    super.visitIsExpression(node);
  }

  @override
  void visitPropertyAccess(PropertyAccess node) {
    if (node.propertyName.name == 'runtimeType') {
      _check(node, 'Чтение runtimeType', node.realTarget.staticType);
    }
    super.visitPropertyAccess(node);
  }

  @override
  void visitPrefixedIdentifier(PrefixedIdentifier node) {
    if (node.identifier.name == 'runtimeType') {
      _check(node, 'Чтение runtimeType', node.prefix.staticType);
    }
    super.visitPrefixedIdentifier(node);
  }

  void _checkPattern(DartPattern node, TypeAnnotation? type) {
    if (type != null) {
      _check(node, 'Сопоставление по типу', node.matchedValueType, type.type);
    }
  }

  @override
  void visitObjectPattern(ObjectPattern node) {
    _checkPattern(node, node.type);
    super.visitObjectPattern(node);
  }

  @override
  void visitCastPattern(CastPattern node) {
    _checkPattern(node, node.type);
    super.visitCastPattern(node);
  }

  @override
  void visitDeclaredVariablePattern(DeclaredVariablePattern node) {
    _checkPattern(node, node.type);
    super.visitDeclaredVariablePattern(node);
  }

  @override
  void visitWildcardPattern(WildcardPattern node) {
    _checkPattern(node, node.type);
    super.visitWildcardPattern(node);
  }
}
