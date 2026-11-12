# MyBinder Configuration (ARTE 2.0)

This directory contains the configuration files required to run the ARTE 2.0 executable research compendium on [MyBinder.org](https://mybinder.org/), a free public cloud service that instantiates interactive, executable computational environments directly from GitHub repositories.

---

## Purpose

Unlike the `docker/` directory (designed for local host active development with persistent caches and volumes), the `.binder/` configuration establishes an **ephemeral and hermetic** cloud environment for immediate verification of reproducibility by reviewers, editors, and readers:

- Replicate the compendium without installing Docker, R, or Python locally;
- Interactively explore the manuscript, Jupyter notebooks, and R scripts in your browser;
- Test complete document compilation via the Quarto CLI with a single click.

> **Note:** MyBinder sessions are temporary (up to ~12 hours) and non-persistent. The primary goal is inspection and validation of the published research article.

---

## 1-Click Launch

Click the badge below to launch ARTE 2.0 directly in your browser:

[![Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/phdpablo/arte/new_infra)

---

## How to Use on MyBinder

1. **Instant Startup (~1 minute):** Thanks to the pre-compiled canonical base image `phdpablo/arte:binder` on Docker Hub, MyBinder does not need to restore dozens of R, Python, or LaTeX libraries from scratch. The environment loads in seconds with RStudio Server, JupyterLab, Quarto CLI 1.9.37, and TinyTeX 2026 ready to execute.
2. **Polyglot Environment in JupyterLab:** The default interface opens in **JupyterLab**, where you can:
   - Run Python computational notebooks (`Scripts/AnalysisScripts/demo_python.ipynb`);
   - Open and execute R notebooks using the native `IRkernel`;
   - Click the **RStudio** icon in the Launcher to open a full **RStudio Server** session in a new browser tab (via `jupyter-rsession-proxy`).
3. **Compiling the Compendium via Terminal:**
   Open a Terminal inside JupyterLab (or RStudio Server) and run:
   ```bash
   quarto render
   ```
4. **Inspecting Rendered Outputs:**
   Compiled artifacts are placed in the `docs/` folder:
   - Dynamic interactive web book: `docs/index.html`
   - Editorial submission PDF: `docs/ARTE.pdf`
