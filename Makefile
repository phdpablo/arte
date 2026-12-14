# =============================================================================
# ARTE 2.0 - Reproducible Research Automation Makefile
# =============================================================================
# Native host commands (Level 1) and Docker commands (Level 2)
# =============================================================================

.PHONY: help render render-html render-pdf preview clean \
        docker-dev docker-rstudio docker-jupyter docker-audit docker-down docker-build

COMPOSE_FILE = docker/docker-compose.yml
-include docker/.env
ARTE_IMAGE ?= phdpablo/arte:2.0

# Interactive default help
help:
	@echo "============================================================================="
	@echo "  ARTE 2.0 - Compendium Automation Commands"
	@echo "============================================================================="
	@echo "  LOCAL COMMANDS (Level 1 - Requires local Quarto, R, and Python):"
	@echo "    make render          - Build complete compendium (HTML + PDF)"
	@echo "    make render-html     - Build HTML web book only"
	@echo "    make render-pdf      - Build submission PDF only via LuaLaTeX"
	@echo "    make preview         - Start Quarto live-reload preview server"
	@echo "    make clean           - Remove local build caches"
	@echo ""
	@echo "  DOCKER COMMANDS (Level 2 - Requires Docker Desktop):"
	@echo "    make docker-dev      - Start full development environment (RStudio 8787 + Jupyter 8888)"
	@echo "    make docker-rstudio  - Start dedicated RStudio Server (port 8787)"
	@echo "    make docker-jupyter  - Start dedicated JupyterLab (port 8888)"
	@echo "    make docker-audit    - Run 1-command headless blind reproducibility audit"
	@echo "    make docker-down     - Stop running Docker containers preserving caches"
	@echo "    make docker-build    - Rebuild Docker base image locally (override: ARTE_IMAGE=user/repo:1.0)"
	@echo "============================================================================="

# -----------------------------------------------------------------------------
# Local Commands (Level 1)
# -----------------------------------------------------------------------------
render:
	quarto render

render-html:
	quarto render --to html

render-pdf:
	quarto render --to pdf

preview:
	quarto preview

clean:
	rm -rf .quarto _freeze
	@echo "Build caches cleaned."

# -----------------------------------------------------------------------------
# Docker Commands (Level 2)
# -----------------------------------------------------------------------------
docker-dev:
	ARTE_IMAGE=$(ARTE_IMAGE) docker compose -f $(COMPOSE_FILE) up -d dev
	@echo "Dev service running: RStudio at http://127.0.0.1:8787 | Jupyter at http://127.0.0.1:8888/lab"

docker-rstudio:
	ARTE_IMAGE=$(ARTE_IMAGE) docker compose -f $(COMPOSE_FILE) up -d rstudio
	@echo "RStudio Server running: http://127.0.0.1:8787"

docker-jupyter:
	ARTE_IMAGE=$(ARTE_IMAGE) docker compose -f $(COMPOSE_FILE) up -d jupyter
	@echo "JupyterLab running: http://127.0.0.1:8888/lab"

docker-audit:
	ARTE_IMAGE=$(ARTE_IMAGE) docker compose -f $(COMPOSE_FILE) --profile audit run --rm audit

docker-down:
	ARTE_IMAGE=$(ARTE_IMAGE) docker compose -f $(COMPOSE_FILE) down

docker-build:
	docker build -t $(ARTE_IMAGE) -f docker/Dockerfile .
