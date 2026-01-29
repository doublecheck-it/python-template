## Quality Assurance Makefile.
include make/common.mk

.PHONY: fmt lint test qa

fmt: ## Format codebase
	$(RUN) $(POETRY) run ruff format .

lint: ## Lint codebase
	$(RUN) $(POETRY) run ruff check .

test: ## Run tests
	$(RUN) $(POETRY) run pytest -q

qa: fmt lint test
