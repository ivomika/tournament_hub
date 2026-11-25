APP_DIR := apps/tournament_app
FLUTTER ?= flutter
NODE ?= node
DART ?= dart
SUPPORTED_PLATFORMS := android ios linux macos web windows
DESKTOP_PLATFORMS := linux macos windows

ifeq ($(OS),Windows_NT)
HOST_PLATFORM := windows
PYTHON ?= py -3
else
HOST_OS := $(shell uname -s)
PYTHON ?= python3
ifeq ($(HOST_OS),Darwin)
HOST_PLATFORM := macos
else ifeq ($(HOST_OS),Linux)
HOST_PLATFORM := linux
else
HOST_PLATFORM := unknown
endif
endif

PLATFORM ?= $(HOST_PLATFORM)
DOMAIN_CHECK_PORT ?= 8090

.DEFAULT_GOAL := help

.PHONY: help bootstrap check-platform check-desktop-host run build build-host \
	build-macos build-windows build-linux analyze clean domain-check domain-check-generate domain-check-validate domain-check-test architecture-check architecture-test theme-check theme-test

help:
	@printf '%s\n' \
		'Команды TournamentHUB:' \
		'  make bootstrap                Получить зависимости Flutter.' \
		'  make run [PLATFORM=$(HOST_PLATFORM)] Запустить приложение на выбранной платформе.' \
		'  make build                    Собрать приложение для платформы текущего компьютера.' \
		'  make build PLATFORM=web       Собрать Web-версию.' \
		'  make build-macos              Собрать macOS-версию на macOS.' \
		'  make build-windows            Собрать Windows-версию на Windows.' \
		'  make build-linux              Собрать Linux-версию на Linux.' \
		'  make analyze                  Запустить Flutter analyzer.' \
		'  make architecture-check       Проверить импорты и границы Flutter-слоёв.' \
		'  make architecture-test        Проверить checker и архитектуру приложения.' \
		'  make theme-check              Проверить запрет primitives/raw styles в production.' \
		'  make theme-test               Проверить AST guard и реакцию UI на смену темы.' \
		'  make domain-check             Запустить Web viewer Domain-архитектуры.' \
		'  make domain-check-generate    Пересобрать карту из Dart declarations.' \
		'  make domain-check-validate    Проверить карту против Domain-кода.' \
		'  make domain-check-test        Проверить структуру и цепочку Tournament.finish().' \
		'  make clean                    Очистить Flutter-артефакты.' \
		'' \
		'Поддерживаемые PLATFORM: android, ios, linux, macos, web, windows.'

bootstrap:
	cd $(APP_DIR) && $(FLUTTER) pub get

check-platform:
	@case " $(SUPPORTED_PLATFORMS) " in *" $(PLATFORM) "*) ;; *) \
		echo "Неподдерживаемая PLATFORM: $(PLATFORM)"; exit 2 ;; \
	esac

check-desktop-host:
	@case " $(DESKTOP_PLATFORMS) " in *" $(PLATFORM) "*) \
		if [ "$(HOST_PLATFORM)" != "$(PLATFORM)" ]; then \
			echo "Сборка $(PLATFORM) требует нативный $(PLATFORM) toolchain. Текущий host: $(HOST_PLATFORM)."; \
			exit 2; \
		fi ;; \
	*) ;; \
	esac

run: check-platform check-desktop-host
	cd $(APP_DIR) && $(FLUTTER) run -d $(PLATFORM)

build: check-platform check-desktop-host
	cd $(APP_DIR) && $(FLUTTER) build $(PLATFORM)

build-host:
	$(MAKE) build PLATFORM=$(HOST_PLATFORM)

build-macos:
	$(MAKE) build PLATFORM=macos

build-windows:
	$(MAKE) build PLATFORM=windows

build-linux:
	$(MAKE) build PLATFORM=linux

analyze:
	cd $(APP_DIR) && $(FLUTTER) analyze

clean:
	cd $(APP_DIR) && $(FLUTTER) clean

domain-check:
	$(PYTHON) tools/domain-check/serve.py $(DOMAIN_CHECK_PORT)

domain-check-generate:
	cd tools/domain-check && $(DART) run bin/generate.dart

domain-check-validate:
	cd tools/domain-check && $(DART) run bin/generate.dart --check

domain-check-test: domain-check-validate
	$(NODE) --test tools/domain-check/test/graph.test.cjs

architecture-check:
	cd tools/domain-check && $(DART) run bin/check_flutter_architecture.dart

architecture-test:
	cd tools/domain-check && $(DART) run test/layer_structure_test.dart
	cd tools/domain-check && $(DART) run test/navigation_boundaries_test.dart
	cd tools/domain-check && $(DART) run test/code_readability_test.dart
	cd tools/domain-check && $(DART) run test/top_level_functions_test.dart
	cd tools/domain-check && $(DART) run bin/check_flutter_architecture.dart --self-test
	cd tools/domain-check && $(DART) run test/theme_boundaries_test.dart
	$(MAKE) architecture-check

# Контракт темы проверяется и общим architecture checker.
theme-check:
	DART="$(DART)" $(PYTHON) tools/check_theme_contract.py --static-only

theme-test:
	DART="$(DART)" FLUTTER="$(FLUTTER)" $(PYTHON) tools/check_theme_contract.py
