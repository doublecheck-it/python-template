VENV ?= .venv
POETRY ?= $(VENV)/bin/poetry

HOST_VENV ?= .venv

USE_DEV_CONTAINER ?= 1
DEV_COMPOSE_FILE ?= dev/dev-container/dev.docker-compose.yaml
DEV_COMPOSE_SERVICE ?= devcontainer
DEV_CONTAINER_VENV=.devcontainer/.venv

ifeq ($(USE_DEV_CONTAINER),1)
RUN = docker compose -f $(DEV_COMPOSE_FILE) exec $(DEV_COMPOSE_SERVICE)
VENV = $(DEV_CONTAINER_VENV)
else
RUN =
endif
