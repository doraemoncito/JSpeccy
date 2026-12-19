MAKEFILE_DIR := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))
PROJECT_ROOT := $(abspath $(MAKEFILE_DIR)..)

DOCKER ?= docker
IMAGE ?= jspeccy-zx-devcontainer:local
CONTAINER ?= jspeccy-zx-devcontainer
WORKSPACE_PATH ?= /workspace

.PHONY: help build start shell stop

help:
	@printf '%s\n' \
		'build  Build the ZX Spectrum development image' \
		'start  Start the container and open a shell' \
		'shell  Open a shell in the running container' \
		'stop   Stop the container without removing it'

build:
	$(DOCKER) build --tag "$(IMAGE)" --file "$(MAKEFILE_DIR)Dockerfile" "$(MAKEFILE_DIR)"

start:
	@if ! $(DOCKER) image inspect "$(IMAGE)" >/dev/null 2>&1; then \
		printf 'Image %s not found; run make -C .devcontainer build first.\n' "$(IMAGE)" >&2; \
		exit 1; \
	fi
	@if $(DOCKER) container inspect "$(CONTAINER)" >/dev/null 2>&1; then \
		if [ "$$($(DOCKER) inspect --format='{{.State.Running}}' "$(CONTAINER)")" != true ]; then \
			$(DOCKER) start "$(CONTAINER)" >/dev/null; \
		fi; \
	else \
		$(DOCKER) run --detach --name "$(CONTAINER)" --user vscode \
			--mount "type=bind,source=$(PROJECT_ROOT),target=$(WORKSPACE_PATH)" \
			--workdir "$(WORKSPACE_PATH)" "$(IMAGE)" sleep infinity; \
	fi
	$(MAKE) --no-print-directory shell

shell:
	@if ! $(DOCKER) container inspect "$(CONTAINER)" >/dev/null 2>&1 || \
		[ "$$($(DOCKER) inspect --format='{{.State.Running}}' "$(CONTAINER)")" != true ]; then \
		printf 'Container %s is not running; run make -C .devcontainer start.\n' "$(CONTAINER)" >&2; \
		exit 1; \
	fi
	$(DOCKER) exec --user vscode --interactive --tty "$(CONTAINER)" bash

stop:
	@if $(DOCKER) container inspect "$(CONTAINER)" >/dev/null 2>&1 && \
		[ "$$($(DOCKER) inspect --format='{{.State.Running}}' "$(CONTAINER)")" = true ]; then \
		$(DOCKER) stop "$(CONTAINER)"; \
	else \
		printf 'Container %s is not running.\n' "$(CONTAINER)"; \
	fi