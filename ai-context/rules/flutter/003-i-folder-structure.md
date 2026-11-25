# R-003.i. Структура каталогов Flutter

## Применение

Правило обязательно при добавлении или переносе исходников Flutter-клиента. Дерево описывает целевое размещение. Папки создаются по мере появления файлов.

## Общая структура

```text
apps/tournament_app/
├── lib/
│   ├── main.dart
│   ├── main_widgetbook.dart
│   ├── app/
│   │   ├── bootstrap/
│   │   │   ├── entrypoints/
│   │   │   ├── steps/
│   │   │   └── execution/
│   │   ├── navigation/
│   │   │   ├── routes/
│   │   │   ├── guards/
│   │   │   ├── effects/
│   │   │   └── coordination/
│   │   ├── composition/
│   │   │   ├── dependencies/
│   │   │   ├── bindings/
│   │   │   └── lifecycle/
│   │   └── config/
│   │       ├── models/
│   │       └── loaders/
│   ├── domain/
│   │   ├── domain.dart
│   │   ├── base/
│   │   │   ├── models/
│   │   │   ├── entity/
│   │   │   ├── use_cases/
│   │   │   ├── ports/
│   │   │   └── exceptions/
│   │   └── <business_block>/
│   │       ├── models/
│   │       ├── entity/
│   │       ├── use_cases/
│   │       ├── ports/
│   │       └── exceptions/
│   ├── infrastructure/
│   │   ├── base/
│   │   │   └── <mechanism>/          # storage, network и другие
│   │   │       ├── adapters/
│   │   │       ├── client/
│   │   │       ├── dto/
│   │   │       ├── mapper/
│   │   │       ├── formatters/
│   │   │       ├── contract/
│   │   │       └── exceptions/
│   │   └── <business_block>/
│   │       ├── adapters/
│   │       ├── client/
│   │       ├── dto/
│   │       ├── mapper/
│   │       ├── formatters/
│   │       ├── contract/
│   │       └── exceptions/
│   ├── presentation/
│   │   ├── controller/
│   │   │   └── <scope>/
│   │   ├── state/
│   │   │   └── <scope>/
│   │   │       ├── <scope>_state.dart
│   │   │       ├── view_model/
│   │   │       └── mapper/
│   │   ├── design_system/
│   │   │   ├── foundation/
│   │   │   ├── components/
│   │   │   │   └── <component>/      # Виджет, тема и golden/
│   │   │   ├── widgets/
│   │   │   │   └── <widget>/         # Композиция, тема и golden/
│   │   │   └── layouts/
│   │   │       └── <layout>/         # Раскладка, тема и golden/
│   │   ├── screens/
│   │   │   └── <screen>/            # Композиция, тема и golden/
│   │   ├── navigation/
│   │   │   └── <screen>/intent/*_intent.dart
│   │   ├── l10n/
│   │   └── widgetbook/
│   │       ├── foundation/
│   │       ├── components/
│   │       ├── widgets/
│   │       ├── layouts/
│   │       └── screens/
│   └── platform/
│       └── <integration>/          # camera, usb и другие
│           ├── contract/
│           └── channels/
├── android/
├── ios/
├── macos/
├── windows/
├── linux/
├── web/
└── test/
```

Файлы реализаций группируются по назначению. Корни слоя, блока и раздела допускают файлы экспорта и точки входа. Не складывай реализации разных типов в корень раздела. Сгенерированные файлы размещаются по правилам своего генератора и R-003.e. Экспорт не расширяет права импорта по R-003.a.

## app

```text
app/
├── bootstrap/
│   ├── entrypoints/
│   ├── steps/
│   └── execution/
├── navigation/
│   ├── routes/
│   ├── guards/
│   ├── effects/
│   └── coordination/
├── composition/
│   ├── dependencies/
│   ├── bindings/
│   └── lifecycle/
└── config/
    ├── models/
    └── loaders/
```

В app разрешены только четыре верхнеуровневых каталога из дерева. Реализации распределяются по назначению внутри них. Имена подпапок в дереве задают базовую раскладку и могут уточняться по назначению.

## domain

```text
domain/
├── domain.dart
├── base/
│   ├── models/
│   ├── entity/
│   ├── use_cases/
│   ├── ports/
│   └── exceptions/
└── <business_block>/
    ├── models/
    ├── entity/
    ├── use_cases/
    ├── ports/
    └── exceptions/
```

Бизнес-блок охватывает предметную область или самостоятельную механику приложения. Папки типов для каждого блока и base ограничены деревом. base содержит базовые контракты и реализации domain. Блоки могут зависеть друг от друга без циклов и использовать base. base не зависит от блоков.

- models — value objects и enum, включая статусы.
- entity — доменные сущности проекта.
- use_cases — сценарии и предметная оркестрация.
- ports — предметный API в форме Dart `abstract interface class …Port`. Суффикс Port зарезервирован для таких контрактов в domain. Классы, реализующие порт, имеют суффикс Adapter.
- exceptions — типизированные ошибки доменных сценариев.

## infrastructure

```text
infrastructure/
├── base/
│   └── <mechanism>/          # storage, network и другие
│       ├── adapters/
│       ├── client/
│       ├── dto/
│       ├── mapper/
│       ├── formatters/
│       ├── contract/
│       └── exceptions/
└── <business_block>/
    ├── adapters/
    ├── client/
    ├── dto/
    ├── mapper/
    ├── formatters/
    ├── contract/
    └── exceptions/
```

Верхний уровень — base и бизнес-блоки. В base разрешена группировка по механикам. Дополнительные категории файлов требуют явного согласования.

- adapters — реализации domain-портов и реализации собственных технических контрактов в base.
- client — плоские клиенты API без предметной оркестрации.
- dto — собственные транспортные модели. Прямой JSON → domain entity запрещён. Структурированные данные сначала декодируются и проверяются в DTO. Для вложенных значений DTO допустимы уже проверенные domain value objects и enum. Для скалярного результата вроде UUID отдельный DTO не требуется.
- mapper — преобразование DTO ↔ domain entity.
- formatters — форматирование строк и других значений.
- contract — собственные технические контракты, включая прослойки над библиотеками.
- exceptions — собственные инфраструктурные ошибки. Ошибки SDK преобразуются на границе интеграции. Реализация domain-порта возвращает доменный исход или ошибку доменного контракта. Presentation локализует исход.

Контракты и модели сторонней библиотеки используются внутри её интеграции. Остальное приложение работает с собственными типами.

## presentation

```text
presentation/
├── controller/
│   └── <scope>/
├── state/
│   └── <scope>/
│       ├── <scope>_state.dart
│       ├── view_model/
│       └── mapper/
├── design_system/
│   ├── foundation/
│   ├── components/
│   │   └── <component>/      # Виджет, тема и golden/
│   ├── widgets/
│   │   └── <widget>/         # Композиция, тема и golden/
│   └── layouts/
│       └── <layout>/         # Раскладка, тема и golden/
├── screens/
│   └── <screen>/            # Композиция, тема и golden/
├── navigation/
│   └── <screen>/intent/*_intent.dart
├── l10n/
└── widgetbook/
    ├── foundation/
    ├── components/
    ├── widgets/
    ├── layouts/
    └── screens/
```

Имя Controller зарезервировано для presentation. Контроллер получает зависимости через конструктор. Публичные действия контроллера запускают бизнес-операции через domain use cases. Переключение формата турнира относится к такому сценарию. У контроллера один публичный getter состояния, публичные поля запрещены. Локальное визуальное состояние компонента допустимо. Навигационное действие экрана передаётся callback, который вызывает навигацию.

State неизменяем и содержит собственные поля состояния, без setters и методов изменения. Прямое хранение domain entity запрещено. State с единственным полем-обёрткой вокруг view model запрещён. Коллекции плоских view models допустимы. Mapper преобразует результат сценария в state.

- Корневой класс состояния каждого scope объявляется как `sealed class`. Если общей структуры полей достаточно, используй одну конкретную реализацию. Объявляй отдельные варианты только для взаимоисключающих состояний, которым требуются разные наборы данных или гарантии. Одного различия в фазе недостаточно: фазу выражай типизированным полем.
- При чтении State работай через поля и getters его публичного контракта. Определяй текущую фазу по типизированному значению поля, например `state.phase == AppPhase.error`. Запрещены приведения типа State через `as` и определение фазы по типу объекта через `is`, `is!`, `runtimeType` или type patterns, включая `switch` по подтипам State. `switch` по типизированному полю разрешён.

## platform

```text
platform/
└── <integration>/          # camera, usb и другие
    ├── contract/
    └── channels/
```

Платформенные контракты и каналы живут в lib/platform. Нативный код размещается в каталогах соответствующей ОС вне lib. Platform работает с ОС, SDK и собственными контрактами. Импортировать platform могут app и infrastructure.

## Проверка

Запреты на `as`, `is`, `is!`, проверку `runtimeType` и сопоставление с типом относятся только к presentation `State` и его подтипам. Для остальных типов это правило таких ограничений не вводит.

На ревью проверь размещение файлов, зависимости между слоями и блоками, публичную поверхность экспорта и преобразования данных на границах.

Для State проверь `sealed` у корня, обоснованность каждого варианта и доступ всех потребителей через общий контракт полей.
