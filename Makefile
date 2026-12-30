.PHONY: help install run up down test test-e2e lint format typecheck check clean

# Variables surchargeables : make run PORT=9000
PORT ?= 8000

help: ## Afficher les commandes disponibles
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-14s\033[0m %s\n", $$1, $$2}'

install: ## Installer les dépendances
	uv sync

run: ## Démarrer l'application en local
	uv run uvicorn src.main:app --reload --port $(PORT)

up: ## Démarrer l'environnement Docker
	docker compose up -d

down: ## Arrêter l'environnement Docker
	docker compose down

test: ## Tests unitaires et d'intégration
	uv run pytest -q

test-e2e: ## Tests end-to-end Playwright
	npx playwright test

lint: ## Analyse statique
	uv run ruff check .

format: ## Formater le code
	uv run ruff format .

typecheck: ## Vérification des types
	uv run mypy src

check: lint typecheck test ## Tout ce que la CI exécute

clean: ## Nettoyer les caches locaux
	rm -rf .pytest_cache .ruff_cache .mypy_cache htmlcov .coverage
