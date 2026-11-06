## Docker Environment for Reproducible Research (ARTE 2.0)

This directory contains the containerization and orchestration files to create a fully reproducible, polyglot (R + Python + Quarto + TinyTeX) computational environment using Docker.

### What's Included

-   **`Dockerfile`**: Defines the custom Docker image (`phdpablo/arte:2.0`), based on `rocker/verse:4.5.2` with Python 3.12, Quarto CLI, IRkernel, and TinyTeX.
-   **`docker-compose.yml`**: Multi-service orchestrator supporting:
    -   `dev`: Dual IDE environment (RStudio Server on port 8787 + JupyterLab on port 8888).
    -   `rstudio`: Dedicated RStudio Server on port 8787.
    -   `jupyter`: Dedicated JupyterLab on port 8888.
    -   `audit`: Headless, one-command blind reproducibility audit (`quarto render` exported to `docs/`).
-   **`arte.bat`**: Unified launcher script for Windows. Supports both an interactive menu (double-click in Explorer or run without arguments) and direct CLI execution (`docker\arte.bat audit`, `rstudio`, `jupyter`, `dev`, `down`, `build`). Automates dynamic loopback IP allocation (`127.0.0.X`), healthchecks, and browser opening.
-   **`entrypoint.sh`**: Internal container initialization script for permission fixes, virtualenv activation, and daemon dispatch.
-   **`jupyter_server_config.py`**: Jupyter Server configuration for unsandboxed Quarto HTML preview.
-   **`Makefile`** (in repository root): Canonical interface for macOS and Linux users (`make docker-dev`, `make docker-audit`, `make docker-rstudio`, `make docker-jupyter`, `make docker-down`).

### Prerequisites

1.  **Docker Desktop**: Ensure Docker Desktop is installed and running (<https://docs.docker.com/get-docker/>).

### Quick Start

#### On Windows

1.  **Interactive Mode:** Double-click `docker\arte.bat` (or run `docker\arte.bat` in Command Prompt / PowerShell) to open the interactive menu:
    -   `[1]` Auditoria de Reprodutibilidade (Headless Quarto Render)
    -   `[2]` RStudio Server (Porta 8787)
    -   `[3]` JupyterLab (Porta 8888)
    -   `[4]` Ambiente Completo Dev (RStudio + JupyterLab)
    -   `[5]` Parar Ambiente (Docker Down)
    -   `[6]` Reconstruir Imagem Docker (Build)
    -   `[0]` Sair
2.  **CLI Mode:** Run commands directly from terminal:
    -   `docker\arte.bat audit`
    -   `docker\arte.bat rstudio`
    -   `docker\arte.bat jupyter`
    -   `docker\arte.bat dev`
    -   `docker\arte.bat down`

#### On macOS / Linux

Use the canonical `Makefile` located at the root of the repository:
-   `make docker-audit`  - Run headless blind audit (`quarto render`)
-   `make docker-dev`    - Launch complete dual-IDE environment (RStudio 8787 + Jupyter 8888)
-   `make docker-rstudio`- Launch RStudio Server
-   `make docker-jupyter`- Launch JupyterLab
-   `make docker-down`   - Stop running containers safely

### Volume Persistence & Multi-Project Isolation

-   **Workspace Sync:** Your root project directory is mounted bidirectionally at `/home/rstudio/project`.
-   **Dependency Volumes:** Named volumes persist `renv_cache`, `renv_library`, `texlive_data`, and project virtualenv.
-   **Local IDE Caches:** IDE configurations are isolated per project inside `docker/cache/` (`.config`, `.local`, `.rstudio`, `.R`, `.pip`, `.jupyter`, `.ipython`).
-   **Dynamic Loopback IP:** On Windows, the launcher searches for free loopback IPs (`127.0.0.1`, `127.0.0.2`...), enabling multiple ARTE projects to run simultaneously without port collisions.
