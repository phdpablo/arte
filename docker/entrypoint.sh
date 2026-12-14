#!/bin/bash
set -e

# Ensure PATH includes Python virtualenv and TinyTeX
export PATH="/opt/venv/bin:/home/rstudio/.TinyTeX/bin/x86_64-linux:$PATH"
export HISTFILE="/home/rstudio/.local/.bash_history"

# Fix permissions on mounted volumes and caches for rstudio user (only if not already UID 1000)
if [ "$(id -u)" = "0" ]; then
  if [ -d /renv ] && [ "$(stat -c %u /renv 2>/dev/null || echo 0)" != "1000" ]; then
    chown rstudio:rstudio /renv 2>/dev/null || true
  fi
  for dir in /renv/cache /renv/library /home/rstudio/.cache /home/rstudio/.TinyTeX /opt/venv /home/rstudio/.config /home/rstudio/.local /home/rstudio/.rstudio /home/rstudio/.R /home/rstudio/.jupyter /home/rstudio/.ipython /home/rstudio/project/.quarto; do
    if [ -d "$dir" ] && [ "$(stat -c %u "$dir" 2>/dev/null || echo 0)" != "1000" ]; then
      chown -R rstudio:rstudio "$dir" 2>/dev/null || true
    fi
  done
  rm -rf /home/rstudio/project/.quarto/quarto-session-temp* 2>/dev/null || true
fi

# Operating mode (default: all)
MODE="${1:-all}"

case "$MODE" in
  rstudio)
    echo "[ARTE 2.0] Starting RStudio Server on port 8787..."
    exec /init
    ;;
  jupyter)
    echo "[ARTE 2.0] Starting JupyterLab on port 8888..."
    exec su rstudio -c "/opt/venv/bin/jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --ServerApp.token='' --ServerApp.password='' --notebook-dir=/home/rstudio/project"
    ;;
  all)
    echo "[ARTE 2.0] Starting RStudio Server (8787) and JupyterLab (8888)..."
    su rstudio -c "/opt/venv/bin/jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --ServerApp.token='' --ServerApp.password='' --notebook-dir=/home/rstudio/project" &
    exec /init
    ;;
  *)
    exec "$@"
    ;;
esac
