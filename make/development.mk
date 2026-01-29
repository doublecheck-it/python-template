## Development tasks. Manages dependencies, testing, and other dev-related work
include make/common.mk

poetry-install: ## Install project dependencies including dev tools
	$(RUN) $(POETRY) install

app-up: ## Run the application in detached mode
	docker compose -f $(APP_COMPOSE) up -d --build

app-down: ## Stop the application
	docker compose -f $(APP_COMPOSE) down 

app-run: ## Run the application
	docker compose -f $(APP_COMPOSE) up --build
	
app-logs: ## Show logs of the running application
	docker compose -f $(APP_COMPOSE) logs -f

.PHONY: poetry-install app-up app-down app-run app-logs 
