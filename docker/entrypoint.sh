#!/bin/bash
set -e

# Assegurar que o PATH inclui o ambiente virtual Python e o TinyTeX
export PATH="/opt/venv/bin:/home/rstudio/.TinyTeX/bin/x86_64-linux:$PATH"
export HISTFILE="/home/rstudio/.local/.bash_history"

# Corrigir permissoes de volumes montados e caches para o usuario rstudio
if [ "$(id -u)" = "0" ]; then
  chown -R rstudio:rstudio /renv /home/rstudio/.cache /home/rstudio/.TinyTeX /opt/venv /home/rstudio/.config /home/rstudio/.local /home/rstudio/.rstudio /home/rstudio/.R /home/rstudio/.jupyter /home/rstudio/.ipython /home/rstudio/project/.quarto 2>/dev/null || true
  rm -rf /home/rstudio/project/.quarto/quarto-session-temp* 2>/dev/null || true
fi

# Modo de operacao (padrao: all)
MODE="${1:-all}"

case "$MODE" in
  rstudio)
    echo "[ARTE 2.0] Iniciando RStudio Server na porta 8787..."
    exec /init
    ;;
  jupyter)
    echo "[ARTE 2.0] Iniciando JupyterLab na porta 8888..."
    exec su rstudio -c "/opt/venv/bin/jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --ServerApp.token='' --ServerApp.password='' --notebook-dir=/home/rstudio/project"
    ;;
  all)
    echo "[ARTE 2.0] Iniciando RStudio Server (8787) e JupyterLab (8888)..."
    su rstudio -c "/opt/venv/bin/jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --ServerApp.token='' --ServerApp.password='' --notebook-dir=/home/rstudio/project" &
    exec /init
    ;;
  *)
    exec "$@"
    ;;
esac
