## Quality Assurance Makefile.

DEV_COMPOSE := docker/docker-compose.yml
DEV_SERVICE := dev

define DEV_RUN
docker compose -f $(DEV_COMPOSE) run --rm $(DEV_SERVICE) bash -lc "$(1)"
endef

.PHONY: fmt lint test qa
fmt: ## Format codebase
	$(call DEV_RUN,poetry run ruff format .)

lint: ## Lint codebase
	$(call DEV_RUN,poetry run ruff check .)

test: ## Run tests
	$(call DEV_RUN,poetry run pytest -q)

qa: fmt lint test