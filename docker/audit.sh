#!/bin/bash
set -e

# =============================================================================
# ARTE 2.0 - Auditoria Cega Headless (Quarto Render)
# =============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
COMPOSE_FILE="${SCRIPT_DIR}/docker-compose.yml"

echo "============================================================================="
echo "  Executando Auditoria Cega de Reprodutibilidade (ARTE 2.0)"
echo "  Compilando compêndio completo (HTML + PDF)..."
echo "============================================================================="

docker compose -f "${COMPOSE_FILE}" --profile audit run --rm audit

echo ""
echo "[SUCESSO] Auditoria concluída com sucesso! Artefatos atualizados em docs/"
