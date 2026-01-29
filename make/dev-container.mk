## Dev-Container specific tasks.
include make/common.mk

dev-up: ## Start the dev-container
	docker compose -f $(DEV_COMPOSE_FILE) up -d --build

dev-down: ## Stop the dev-container
	docker compose -f $(DEV_COMPOSE_FILE) down

dev-shell: ## Start a shell inside of the dev-container
	$(RUN) bash -c "source $(DEV_CONTAINER_VENV)/bin/activate && exec bash"

dev-rebuild: ## Rebuild dev-container
	docker compose -f $(DEV_COMPOSE_FILE) up -d --build --force-recreate
