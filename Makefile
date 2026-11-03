# =============================================================================
# ARTE 2.0 - Makefile de Automacao de Pesquisa Reproduzivel
# =============================================================================
# Comandos locais (Nivel 1) e comandos Docker (Nivel 2)
# =============================================================================

.PHONY: help render render-html render-pdf preview clean \
        docker-dev docker-rstudio docker-jupyter docker-audit docker-down docker-build

COMPOSE_FILE = docker/docker-compose.yml

# Ajuda interativa padrao
help:
	@echo "============================================================================="
	@echo "  ARTE 2.0 - Comandos de Automacao do Compendio"
	@echo "============================================================================="
	@echo "  COMANDOS LOCAIS (Nivel 1 - Requer Quarto, R e Python locais):"
	@echo "    make render          - Compila o compendio completo (HTML + PDF)"
	@echo "    make render-html     - Compila apenas a versao web HTML"
	@echo "    make render-pdf      - Compila apenas a versao PDF via LuaLaTeX"
	@echo "    make preview         - Abre o Quarto preview com live-reload"
	@echo "    make clean           - Remove caches locais de compilacao"
	@echo ""
	@echo "  COMANDOS DOCKER (Nivel 2 - Requer Docker Desktop):"
	@echo "    make docker-dev      - Inicia ambiente completo (RStudio 8787 + Jupyter 8888)"
	@echo "    make docker-rstudio  - Inicia apenas o RStudio Server (porta 8787)"
	@echo "    make docker-jupyter  - Inicia apenas o JupyterLab (porta 8888)"
	@echo "    make docker-audit    - Executa auditoria cega headless em 1 comando"
	@echo "    make docker-down     - Encerra os conteineres Docker preservando caches"
	@echo "    make docker-build    - Reconstroi a imagem Docker localmente"
	@echo "============================================================================="

# -----------------------------------------------------------------------------
# Comandos Locais (Nivel 1)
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
	@echo "Caches de compilacao limpos."

# -----------------------------------------------------------------------------
# Comandos Docker (Nivel 2)
# -----------------------------------------------------------------------------
docker-dev:
	docker compose -f $(COMPOSE_FILE) up -d dev
	@echo "Servico dev ativo: RStudio em http://127.0.0.1:8787 | Jupyter em http://127.0.0.1:8888/lab"

docker-rstudio:
	docker compose -f $(COMPOSE_FILE) up -d rstudio
	@echo "RStudio Server ativo: http://127.0.0.1:8787"

docker-jupyter:
	docker compose -f $(COMPOSE_FILE) up -d jupyter
	@echo "JupyterLab ativo: http://127.0.0.1:8888/lab"

docker-audit:
	docker compose -f $(COMPOSE_FILE) --profile audit run --rm audit

docker-down:
	docker compose -f $(COMPOSE_FILE) down

docker-build:
	docker build -t phdpablo/arte:2.0 -f docker/Dockerfile .
