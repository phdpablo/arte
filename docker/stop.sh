#!/bin/bash
set -e

COMPOSE_FILE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/docker-compose.yml"
export PROJECT_NAME=$(basename "$(dirname "$PWD")")

echo "Interrompendo ambiente ARTE 2.0 para o projeto '$PROJECT_NAME'..."
docker compose -f "$COMPOSE_FILE" -p "$PROJECT_NAME" down
echo "Ambiente finalizado com seguranca. Seus dados e caches foram preservados."

exit 0
