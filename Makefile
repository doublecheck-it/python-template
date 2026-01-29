SHELL := /bin/bash
.DEFAULT_GOAL := help

include make/setup.mk
include make/dev-container.mk
include make/development.mk
include make/qa.mk
include make/sec.mk

help: ## Show this help message
	@echo "Available tasks:"
	@echo ""
	@for file in $(MAKEFILE_LIST); do \
		targets=$$(grep -E '^[a-zA-Z_-]+:.*## ' "$$file" 2>/dev/null | sed 's/:.*## /@@/'); \
		if [ -n "$$targets" ]; then \
			name=$$(basename "$$file" .mk); \
			description=$$(grep -E '^##[^#]' "$$file" 2>/dev/null | head -1 | sed 's/^##\s*//'); \
			echo "* $$name:"; \
			if [ -n "$$description" ]; then echo "  $$description"; echo ""; fi; \
			echo "$$targets" | sed 's/:.*## /@@/' | awk -F'@@' '{printf "  \033[36m%-23s\033[0m %s\n", $$1, $$2}' | sort; \
			echo ""; \
		fi; \
	done

.PHONY: help
