## Development specific tasks.

DEV_COMPOSE := docker/docker-compose.yml
DEV_SERVICE := dev

.PHONY: up down shell
dev-up: ## Start the dev-container
	docker compose -f $(DEV_COMPOSE) up -d --build

dev-down: ## Stop the dev-container
	docker compose -f $(DEV_COMPOSE) down

dev-shell: ## Start a shell inside of the dev-container
	docker compose -f $(DEV_COMPOSE) exec $(DEV_SERVICE) bash