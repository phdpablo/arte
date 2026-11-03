#!/bin/bash
set -e

# =============================================================================
# ARTE 2.0 - Launcher Linux/macOS: JupyterLab Dedicado (Porta 8888)
# =============================================================================

COMPOSE_FILE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/docker-compose.yml"
BASE_IP="127.0.0."
IP_SUFFIX=1
OS=$(uname -s)

while true; do
  CURRENT_IP="${BASE_IP}${IP_SUFFIX}"
  PORT_IN_USE=0

  if [[ "$OS" == "Linux" || "$OS" == "Darwin" ]]; then
    if ss -tuln 2>/dev/null | grep -E "(${CURRENT_IP}:8888)" > /dev/null 2>&1 || lsof -i @${CURRENT_IP}:8888 > /dev/null 2>&1; then
      PORT_IN_USE=1
    fi
  elif [[ "$OS" == "MINGW"* || "$OS" == "CYGWIN"* || "$OS" == "MSYS"* ]]; then
    if netstat -an | grep -E "(${CURRENT_IP}:8888)" > /dev/null 2>&1; then
      PORT_IN_USE=1
    fi
  fi

  if [ $PORT_IN_USE -eq 0 ]; then
    break
  fi
  IP_SUFFIX=$((IP_SUFFIX + 1))
done

export RSTUDIO_IP=$CURRENT_IP
export PROJECT_NAME=$(basename "$(dirname "$PWD")")

echo "============================================================================="
echo "  Iniciando ARTE 2.0 (jupyter) para o projeto '$PROJECT_NAME'"
echo "  - JupyterLab: http://$RSTUDIO_IP:8888/lab"
echo "============================================================================="

docker compose -f "$COMPOSE_FILE" -p "$PROJECT_NAME" up -d jupyter

echo "Aguardando inicializacao do JupyterLab..."
for i in $(seq 1 60); do
  if curl -s -o /dev/null -w "%{http_code}" "http://${RSTUDIO_IP}:8888/lab" 2>/dev/null | grep -E "200|302" > /dev/null 2>&1; then
    break
  fi
  sleep 2
done

if command -v xdg-open > /dev/null; then
  xdg-open "http://$RSTUDIO_IP:8888/lab"
elif command -v open > /dev/null; then
  open "http://$RSTUDIO_IP:8888/lab"
elif command -v start > /dev/null; then
  start "http://$RSTUDIO_IP:8888/lab"
else
  echo "Acesse no navegador: http://$RSTUDIO_IP:8888/lab"
fi

exit 0
