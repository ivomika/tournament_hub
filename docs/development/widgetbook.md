# Widgetbook

Widgetbook подключён в Flutter-клиент как отдельный entrypoint. Зависимость — `widgetbook: ^3.25.0`; разрешённая версия — 3.25.0. Основной `lib/main.dart` не менялся. Foundation содержит Colors / Primitive scales, Colors / Dark palette и Typography / Text styles; выбор, tokens и font assets описаны в [foundation](../design/foundation.md).

## Запуск в VS Code

Открыть корень репозитория, выбрать Flutter-устройство, затем в Run and Debug выбрать **Widgetbook** и нажать F5. Профиль **TournamentHUB** запускает основное приложение. Оба профиля находятся в [.vscode/launch.json](../../.vscode/launch.json), используют cwd Flutter-клиента и не фиксируют deviceId.

Из `apps/tournament_app` также можно запустить `flutter run -t lib/main_widgetbook.dart -d <device-id>`. Для web выбрать Edge (web) в VS Code. Профиль не подменяет браузер web-server и сохраняет штатную debug-интеграцию Flutter.

### Окружение запуска Edge на Windows

Профиль Widgetbook задаёт `env.__COMPAT_LAYER` пустым значением. Причина: VS Code в проверенном окружении наследует `__COMPAT_LAYER=DetectorsAppHealth`; с этой переменной воспроизведён сбой Edge `Failed to launch browser after 3 tries`, без неё браузер запускает DevTools и приложение. Пустое значение перекрывает родительскую переменную только для дочернего Flutter-процесса и его браузера. Это не изменяет окружение Windows или совместимость самого VS Code.

Не добавлять `--no-sandbox`, не отключать защиту браузера и не менять SDK ради этого сбоя. Исправление адресует подтверждённую причину; другие причины browser launch failure требуют отдельной диагностики. Обычный профиль TournamentHUB не изменён.

## Структура

- `lib/main_widgetbook.dart` вызывает `app/bootstrap/entrypoints/widgetbook_bootstrap.dart`; bootstrap только выполняет `runApp` оболочки `TournamentWidgetbookApp`.
- Оболочка находится в `presentation/widgetbook/widgetbook_app.dart`, scoped registry — в `widgetbook_catalog.dart`. По решению задачи 33 это заменяет временный standalone main задачи 32; основной main.dart и launcher не менялись.
- Будущие use cases располагаются в собственных папках scopes foundation/components/widgets/screens и используют общие с golden сценарии. [Визуальный workflow](visual-workflow.md) описывает добавление и проверку.
- Foundation showcases используют общий тёмный стиль, реальные bundled fonts и ru ARB. Product screens, addons и Cloud integration не добавлены; chrome инструмента предоставляется пакетом.
- Generator, build_runner и отдельный Widgetbook-проект не добавлены. Транзитивные зависимости пакета, включая widgetbook_annotation, устанавливаются pub resolver, но аннотации и генерация в проекте не используются.

## Проверка

Из `apps/tournament_app`: `flutter test --no-pub` и `flutter analyze --no-pub`. Из корня: `make architecture-test`.

Widget-тест вызывает main_widgetbook.main через package import и проверяет реальный Widgetbook-root, foundation-каталог и отсутствие exceptions/addons/integrations. Для этого checker допускает только import из test в main_widgetbook.dart; runtime-слоям импорт entrypoints не разрешён. Конфигурационный тест проверяет разделение entrypoints, cwd и существование target files. Фактический старт F5 на выбранном устройстве этим тестом не подтверждается. Preview-тесты используют те же builders, что каталог; проверяют contrast, mobile/desktop, scroll и нативные golden по платформам.

Возможности и последующие настройки описаны в официальной [документации Widgetbook](https://docs.widgetbook.io/); подключение дополнительных возможностей выполняется отдельной задачей, когда появятся компоненты.


## Перенос компонентов из UI kit

Для поставленных задач переноса применяется [памятка добавления DS-компонента](design-system-component-workflow.md): реальный элемент и собственная тема, use case в отдельной scoped папке, общие fixtures/builders с native golden. Knobs дополняют фиксированные сценарии; новая генерация/Cloud не подразумеваются. Задачи сначала расширяют уже существующие foundations, затем добавляют компоненты; их статусы ведутся только в [реестре](../../ai-context/task-list.md).

## Контекст реального preview

`Widgetbook.darkTheme` оформляет оболочку каталога. Каждый use case открывается во вложенном приложении: `TournamentWidgetbookApp.appBuilder` обязан передавать основную ThemeData в `FoundationScenarioHost` вместе с intl delegates/locale. Default materialAppBuilder Widgetbook создаёт стандартную тему и теряет наши ThemeExtension; назначение только darkTheme недостаточно.

`flutter test --no-pub test/widgetbook_bootstrap_test.dart` открывает все зарегистрированные use cases через публичный initialRoute настоящего Workbench и проверяет отсутствие build/layout exceptions. Это дополняет standalone comparison/golden tests, которые сами создают корректный контекст и не обнаруживают ошибку подключения каталога. Длинные галереи состояний полей имеют собственную прокрутку.

## Размер preview: Mobile / Desktop

Откройте нужный use case, затем **Addons → Viewport → name**. Доступны `Mobile 390 × 844`, `Desktop 1440 × 900` и `None` (использовать свободную область окна). Это параметры окружения preview в штатном ViewportAddon, поэтому они находятся в Addons, а не в компонентных Knobs. Новых экранов приложения не создаётся.

Размеры берутся из общего `VisualViewport`, совпадают с comparison. Addon меняет constraints и MediaQuery, задаёт DPR1 и платформу Android/macOS; большая область автоматически масштабируется под окно без изменения логического viewport. Bottom sheets/dialogs открываются внутри выбранной области. Основная тема и intl остаются из preview host.

В Components → QR code → access / graphic поле **Knobs → QR payload** меняет кодируемую ссылку; код генерируется заново. Viewport Mobile/Desktop задаёт окружение.

В QR code добавлены фиксированные use cases **Short link**, **Long link**, **Unicode link**. Они используют общий QrPayloadSample и показывают реальные разные данные; `QR payload` остаётся редактируемым. Их mobile/desktop native baselines используют те же fixtures.

Progress indicator и Foundation/Motion/Material3 progress показывают один линейный волнистый M3 Expressive adapter. Reduced motion — статичная волна без показателя процента.

## Естественный размер standalone controls

Viewport задаёт окружение экрана, а не высоту контрола. Для отдельных контролов `ComponentPreview` использует Align: child получает loose constraints. В самом контроле Center с heightFactor из WidgetTheme сохраняет естественную высоту; minHeight задаёт базовый размер и допускает рост под увеличенный текст. Не фиксировать высоту use case числом ради устранения дефекта и не применять IntrinsicHeight к этой простой композиции. Screens со Scaffold сохраняют собственный full-size layout.

Основание: [Flutter constraints](https://docs.flutter.dev/ui/layout/constraints), [Center sizing](https://api.flutter.dev/flutter/widgets/Center-class.html). Регрессия должна запускать реальный Workbench с Mobile/Desktop preset и проверять размер самого контрола, а не только отсутствие exception. Ошибочная высокая картинка в golden сама по себе не доказывает правильность layout.
