## Local development environment setup. Creates virtual environment and configuration files from templates.

# Default values can be overwritten via environment variables (see .envrc)
VENV ?= .venv
SETUP_DIR := dev/setup

setup-poetry: ## Install poetry package manager in venv
	$(VENV)/bin/pip install poetry

setup-venv: ## Create virtual environment
	python3 -m venv $(VENV)
	$(VENV)/bin/pip install --upgrade pip
	
setup-envrc: ## Create .envrc from template (for direnv)
	@if [ ! -f .envrc ]; then \
		cp $(SETUP_DIR)/.envrc_template .envrc; \
		echo "Created .envrc from template"; \
		echo "Run 'direnv allow' to enable (or use 'source .envrc' manually)"; \
	else \
		echo ".envrc already exists"; \
	fi

setup-env: ## Create .env from template
	@if [ ! -f .env ]; then \
		cp $(SETUP_DIR)/.env_template .env; \
		echo "Created .env from template"; \
		echo "Edit .env as needed for your local environment"; \
	else \
		echo ".env already exists"; \
	fi

setup: setup-venv setup-poetry setup-envrc setup-env poetry-install ## Complete local setup (venv + config files only)
	@echo ""
	@echo "Local environment ready!"
	@echo ""
	@echo "Next steps:"
	@echo "  1. Review and customize .envrc and .env if needed"
	@echo "  2. Run 'source .envrc' or 'direnv allow' to load environment"
	@echo "  3. Run 'source .venv/bin/activate'"
	@echo ""
	@echo "Check README.md for more info. Happy developing!"