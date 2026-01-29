## Local development environment setup. Creates virtual environment and configuration files from templates.
include make/common.mk

SETUP_DIR := dev/setup

setup-venv: # Create virtual environment and upgrade pip
	$(RUN) python3 -m venv $(VENV)
	$(RUN) $(VENV)/bin/pip install --upgrade pip

setup-poetry: # Install poetry package manager in venv
	$(RUN) $(VENV)/bin/pip install poetry

install-deps: # Install dependencies with poetry
	$(RUN) $(VENV)/bin/poetry install

setup-envrc: # Create .envrc from template (for direnv)
	@if [ ! -f .envrc ]; then \
		cp $(SETUP_DIR)/.envrc_template .envrc; \
		echo "export USE_DEV_CONTAINER=$(USE_DEV_CONTAINER)" >> .envrc; \
		echo "Created .envrc from template"; \
		echo "Run 'direnv allow' to enable (or use 'source .envrc' manually)"; \
	else \
		echo ".envrc already exists"; \
	fi

setup-env: # Create .env from template
	@if [ ! -f .env ]; then \
		cp $(SETUP_DIR)/.env_template .env; \
		echo "Created .env from template"; \
		echo "Edit .env as needed for your local environment"; \
	else \
		echo ".env already exists"; \
	fi

setup-devcontainer: # Create .devcontainer dir and config
	@if [ "$(USE_DEV_CONTAINER)" != "1" ]; then \
		echo "Skipping .devcontainer setup (USE_DEV_CONTAINER != 1)"; \
		exit 0; \
	fi
	@if [ ! -d .devcontainer ]; then \
		mkdir -p .devcontainer; \
		cp -r $(SETUP_DIR)/.devcontainer .devcontainer; \
		echo "Created .devcontainer configuration"; \
	else \
		echo ".devcontainer already exists"; \
	fi

setup-pre-commit: # Setup pre-commit (on the host) via the .venv
	python3 -m venv $(HOST_VENV)
	$(HOST_VENV)/bin/pip install --upgrade pip pre-commit
	$(HOST_VENV)/bin/pre-commit install

setup: ## Setup dev environment inside devcontainer
	$(MAKE) setup-devcontainer USE_DEV_CONTAINER=1
	$(MAKE) dev-up
	$(MAKE) _setup USE_DEV_CONTAINER=1

setup-no-devcontainer: ## Setup dev environment on host
	$(MAKE) _setup USE_DEV_CONTAINER=0

_setup: setup-venv setup-poetry setup-envrc setup-env install-deps setup-pre-commit
	@echo ""
	@echo "Local environment ready!"
	@echo ""
	@echo "Next steps:"
	@echo "  1. Review and customize .envrc and .env if needed"
	@echo "  2. Run 'source .envrc' or 'direnv allow' to load environment"
	@echo "  3. Run 'source .venv/bin/activate'"
	@echo ""
	@echo "Check README.md for more info. Happy developing!"
