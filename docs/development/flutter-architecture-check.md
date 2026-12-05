# Архитектурная проверка Flutter

`make architecture-check` проверяет Dart-файлы lib/test приложения. `make architecture-test` дополнительно выполняет регрессионные сценарии checker. Используется Dart AST из уже установленного analyzer в `tools/domain-check`; Flutter-билд не запускается.

R-003.i проверяется в два этапа. Синтаксическая проверка требует `sealed` у корней presentation State по соглашению об имени. Проверка с разрешением типов находит `as`, `is/is!`, чтение `runtimeType` и типизированные шаблоны, если исходный или целевой тип принадлежит иерархии presentation State. Подтипы определяются по наследованию, включая классы без суффикса State и значения с выведенным типом. Flutter `State<T>` относится к жизненному циклу виджета. Обычные типы и сравнение поля `phase` под запрет не попадают.

Для проверки типов нужен рабочий package config приложения. Неизвестный статический тип сам по себе не служит основанием для замечания. Сгенерированные файлы, исключённые настройками анализатора, по-прежнему проходят синтаксическую проверку.

## Контракт

Import, export, part, part of и conditional-ветви используют package/dart URI. Проверяются существование файла, допустимый слой и направление зависимости. App может связывать все слои, infrastructure импортирует domain и platform, presentation импортирует domain. Внутренние импорты слоя разрешены. Доступ к domain из других слоёв проходит через `domain/domain.dart`. [Матрица зависимостей](../architecture/layer-boundaries.md)

В корне lib разрешены main.dart и main_*.dart. Их внутренние импорты ведут только в app. Остальные файлы находятся в одном из пяти слоёв. Вызов bootstrap из точки входа проверяется при ревью.

Test может использовать все runtime-слои через package URI. Package URI всегда относится к lib, а не к test. Относительные импорты между тестовыми helpers также запрещены: для общих тестовых helpers нужен самостоятельный Dart-пакет либо отдельное документированное решение; checker не придумывает несуществующий package-путь к test.

Задача 32 определяет узкое тестовое исключение: import из test в lib/main_widgetbook.dart разрешён для проверки самостоятельного Widgetbook entrypoint. Другие entrypoints, export/part и runtime-зависимости такого разрешения не получают. Временная организация самого Widgetbook описана в [руководстве](widgetbook.md).

Domain допускает dart:core, async, collection, convert, math и typed_data. Допущенных внешних domain-пакетов пока нет. Добавление требует решения по R-003.c и изменения allowlist checker с regression case. Остальные слои могут использовать внешние пакеты; библиотечные типы в публичных контрактах всё равно проверяются при review.

## Границы

Чекер проверяет зависимости, размещение и часть синтаксических контрактов. Бизнес-правила, DI, публичные SDK-типы и непрямое поведение внешних пакетов проверяются при ревью. Для генераторов проверяются точные относительные связи: sibling import двух файлов локализации в `presentation/l10n/generated` и парные `part`/`part of` файлов `app_routes.dart` и `app_routes.g.dart` в `app/navigation/routes`. Для остальных связей требуется package/dart URI.

Ошибки выводятся с файлом, строкой и rule ID; любой finding даёт ненулевой exit code. Синтаксические ошибки Dart и неизвестные URI также приводят к отказу. Анализ не исполняет код приложения.

## Theme boundaries (R-003.d)

Общий checker вызывает theme AST guard. `make theme-test` / `python3 tools/check_theme_contract.py` дополняет структурную проверку регрессиями и реальной runtime заменой темы. Полный контракт, разрешённые tooling boundaries и пределы parse-only анализа — [runtime foundation](../architecture/runtime-theme-foundation.md).

## Функции классов (R-003.g)

Checker проверяет top-level FunctionDeclaration (включая getters/setters) и прямые lambda initializers, в том числе parenthesized. Проверяются все lib/test, без исключения Widgetbook/domain/generated каталогов. Точечные framework hooks перечислены в [контракте функций классов](../architecture/class-owned-functions.md). В part libraries эти hooks не допускаются. Прежнее соблюдение imports и theme boundaries не отменяет новый запрет. `make architecture-test` выполняет отдельный test/top_level_functions_test.dart перед остальной регрессией.
