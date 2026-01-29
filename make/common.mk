VENV ?= .venv
POETRY ?= $(VENV)/bin/poetry

USE_DEV_CONTAINER ?= 1
DEV_COMPOSE_FILE ?= dev/dev-container/dev.docker-compose.yaml
DEV_COMPOSE_SERVICE ?= devcontainer

ifeq ($(USE_DEV_CONTAINER),1)
RUN = docker compose -f $(DEV_COMPOSE_FILE) exec $(DEV_COMPOSE_SERVICE)
else
RUN =
endif