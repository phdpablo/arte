# Artigo Reprodutível sobre como Escrever Artigos Reprodutíveis: Operacionalizando o Framework ARTE via Skills para Agentes de IA

> **A Reproducible Article on How to Write Reproducible Articles: Operationalizing the ARTE Framework via Skills for AI Agents**  
> **Authors:** Pablo Rogers & Ricardo Limongi  
> **Repository:** [https://github.com/phdpablo/arte](https://github.com/phdpablo/arte)  
> **Live Dynamic Book:** [https://phdpablo.github.io/arte/](https://phdpablo.github.io/arte/)

---

<p align="center">
  <a href="https://mybinder.org/v2/gh/phdpablo/arte/new_infra"><img src="https://mybinder.org/badge_logo.svg" alt="Launch on Binder"></a>
  <a href="https://codespaces.new/phdpablo/arte?ref=new_infra"><img src="https://img.shields.io/badge/Codespaces-Open-blue?logo=github" alt="Open in Codespaces"></a>
  <a href="https://bar.anpad.org.br/index.php/bar/article/view/722"><img src="https://img.shields.io/badge/Cite%20BAR%20Article-PDF-red" alt="Cite BAR Article"></a>
  <a href="https://www.projecttier.org/tier-protocol/protocol-4-0/"><img src="https://img.shields.io/badge/TIER%20Protocol-4.0-green" alt="TIER Protocol 4.0"></a>
  <a href="https://phdpablo.github.io/arte/"><img src="https://img.shields.io/badge/GitHub%20Pages-Live%20Book-blue?logo=github" alt="GitHub Pages"></a>
  <a href="https://osf.io/njdq5/"><img src="https://img.shields.io/badge/OSF-10.17605/OSF.IO/NJDQ5-blue" alt="OSF"></a>
  <a href="https://doi.org/10.5281/zenodo.17057679"><img src="https://zenodo.org/badge/DOI/10.5281/zenodo.17057679.svg" alt="Zenodo DOI"></a>
  <a href="https://creativecommons.org/licenses/by-nc/4.0/"><img src="https://img.shields.io/badge/License-CC%20BY--NC%204.0-lightgrey.svg" alt="License"></a>
  <br>
  <a href="https://www.r-project.org/"><img src="https://img.shields.io/badge/R-4.5.2%20%7C%204.4.2-276DC3?logo=r" alt="R version"></a>
  <a href="https://www.python.org/"><img src="https://img.shields.io/badge/Python-3.12-3776AB?logo=python" alt="Python version"></a>
  <a href="https://quarto.org/"><img src="https://img.shields.io/badge/Quarto-1.9.37-447099?logo=quarto" alt="Quarto version"></a>
  <a href="https://hub.docker.com/r/phdpablo/arte"><img src="https://img.shields.io/badge/Docker-phdpablo%2Farte%3A2.0-2496ED?logo=docker" alt="Docker Hub"></a>
  <a href="https://rstudio.github.io/renv/"><img src="https://img.shields.io/badge/renv-1.3.1-blue" alt="renv version"></a>
  <a href="https://tug.org/texlive/"><img src="https://img.shields.io/badge/LaTeX-TinyTeX%202026-black" alt="TinyTeX"></a>
</p>

---

## Overview & Scientific Philosophy

The **Article Reproducibility Template and Environment (ARTE 2.0)** is an open-science framework designed to bridge the persistent *implementation gap* in empirical research. While open science and data-sharing mandates have expanded across academic publishing, real-world computational replication remains fragile: libraries suffer from software rot, operating systems alter numerical outputs, and proprietary analytical pipelines restrict access.

ARTE 2.0 overcomes these barriers through five architectural cornerstones:

1. **The Self-Exemplifying Executable Compendium (*Meta-Article*):**
   The repository **is the article itself**. The manuscript explains reproducibility, the TIER Protocol 4.0, containerization, and AI governance while simultaneously running its own empirical models and compiling itself in real time into both an interactive web book (`docs/index.html`) and an editorial submission PDF (`docs/ARTE.pdf`).
2. **Pragmatic Polyglot Core (R 4.5.2 + Python 3.12):**
   Eliminates toolchain dogmatism by fully unifying the two dominant languages of applied data science:
   - **R:** Model estimation, psychometrics, and structural equations via `lavaan` and `semPlot`;
   - **Python:** Data manipulation and high-dimensional visualization via `pandas`, `matplotlib`, and `seaborn` inside native computational notebooks (`.ipynb`), embedded seamlessly into the manuscript via Quarto shortcodes.
3. **IDE-Agnostic Engine (Quarto CLI 1.9.37):**
   The **Quarto CLI** acts as the sovereign rendering orchestrator (`quarto render`, `quarto preview`). Authors work freely in RStudio, VS Code, Positron, JupyterLab, or Neovim without creating proprietary project lock-in.
4. **Graduated Reproducibility Spectrums:**
   Recognizing that researchers possess diverse computational literacies and institutional constraints, ARTE 2.0 provides three distinct, non-exclusionary execution tiers:
   - **Level 1 (Native Host):** Fast local execution without Docker via `renv` and Python virtualenv;
   - **Level 2 (Isolated Containerization):** Multi-service Docker architecture with 1-click execution (`arte.bat` / `Makefile`) and Dev Containers;
   - **Level 3 (Ubiquitous Cloud):** Zero-install replication via **GitHub Codespaces** (Azure VM) and **MyBinder.org** (browser).
5. **Deterministic AI Agent Governance Layer:**
   Formalizes the world's first open-specification **Agent Skills suite** (`.agents/skills/`), enforcing deterministic guardrails for LLM agents (Claude Code, Gemini CLI, Cursor, Windsurf, Roo Code). AI assistants are programmatically constrained to respect Project TIER 4.0 raw data immutability, relative path discipline, and lockfile integrity.

---

## Visual Architecture & Project Roadmaps

### Folder Structure (TIER Protocol 4.0 + ARTE 2.0)
The compendium adheres strictly to the **Project TIER Protocol 4.0** data governance standard, augmented with dedicated layers for modern publishing (`Article/`), containerization (`docker/`), cloud execution (`.binder/`, `.devcontainer/`), and autonomous AI agents (`.agents/`).

<p align="center">
  <img src="Output/arte-folders.jpg" alt="ARTE 2.0 Folder Architecture" width="950">
</p>

### The Reproducibility Transit Journey
ARTE 2.0 structures computational adoption as a metro transit network. Researchers can board at basic levels and progress toward total hermetic containerization and autonomous AI workflows as their project requirements evolve.

<p align="center">
  <img src="Output/roadmap2.jpg" alt="ARTE Reproducibility Spectrum Roadmap" width="950">
</p>

---

## Table of Contents

- [The Three Adoption Spectrums](#the-three-adoption-spectrums)
- [Quick Start](#quick-start)
  - [Option A: 1-Click Cloud Verification (Zero Setup)](#option-a-1-click-cloud-verification-zero-setup)
  - [Option B: 1-Click Local Docker (Recommended for Reviewers)](#option-b-1-click-local-docker-recommended-for-reviewers)
  - [Option C: Native Host Execution (No Docker)](#option-c-native-host-execution-no-docker)
- [Docker Environment & Multi-Service Architecture](#docker-environment--multi-service-architecture)
  - [Basic Operations: Unified Launcher (Windows) & Makefile (Unix)](#basic-operations-unified-launcher-windows--makefile-unix)
  - [The Five Operational Modes](#the-five-operational-modes)
  - [Multi-Project Isolation & Dynamic Loopback IPs](#multi-project-isolation--dynamic-loopback-ips)
  - [Persistent Caches & Volume Masking](#persistent-caches--volume-masking)
  - [Dev Containers (VS Code & GitHub Codespaces)](#dev-containers-vs-code--github-codespaces)
- [Compendium Anatomy & TIER Protocol 4.0](#compendium-anatomy--tier-protocol-40)
- [Polyglot Empirical Demonstrations](#polyglot-empirical-demonstrations)
  - [Demo 1 (R): Smart CFA & The Dual-Audience Pattern](#demo-1-r-smart-cfa--the-dual-audience-pattern)
  - [Demo 2 (Python): 4 Cs Diamonds Panel via Notebook Embed](#demo-2-python-4-cs-diamonds-panel-via-notebook-embed)
- [Autonomous AI Agent Layer (`.agents/skills/`)](#autonomous-ai-agent-layer-agentsskills)
- [Daily Authoring Workflow](#daily-authoring-workflow)
- [Publishing & Long-Term Archiving](#publishing--long-term-archiving)
- [Useful Commands Cheat Sheet](#useful-commands-cheat-sheet)
- [Troubleshooting & FAQ](#troubleshooting--faq)
- [Citation & Scholarly Works](#citation--scholarly-works)
- [License](#license)

---

## The Three Adoption Spectrums

| Adoption Spectrum | Target Audience | Technology Stack | Access Command | Primary Interface |
| :--- | :--- | :--- | :--- | :--- |
| **Level 1: Native Host** *(Basic)* | Authors wanting maximum speed; environments without Docker | `renv` (R 4.5.2) + Python `.venv` (3.12) + Quarto CLI | `quarto render` or `make render` | Local IDE (RStudio Desktop, Positron, VS Code) |
| **Level 2: Containerized** *(Intermediate)* | Blind peer reviewers, replication auditors, production authors | Docker Compose + Multi-Service (`rocker/verse:4.5.2`) | Windows: `docker\arte.bat`<br>Unix: `make docker-dev` | Dual IDE: RStudio (8787) + JupyterLab (8888) |
| **Level 2b: Dev Containers** *(Intermediate)* | VS Code & Codespaces users needing full container isolation | `.devcontainer/devcontainer.json` | `Dev Containers: Reopen in Container` | VS Code Desktop integrated with Docker container |
| **Level 3: Cloud Ubiquity** *(Advanced)* | Zero-install reviewers, readers without local computational tools | GitHub Codespaces (Azure VM) & MyBinder.org | Badges at top of README | Browser-based VS Code, JupyterLab, or RStudio |

---

## Quick Start

### Option A: 1-Click Cloud Verification (Zero Setup)

Experience full interactive reproducibility directly in your web browser without installing any software:

1. **MyBinder (Ephemeral Inspection & Zero Login):**
   - Click the **[Launch on Binder](https://mybinder.org/v2/gh/phdpablo/arte/new_infra)** badge.
   - The environment instantiates in ~1 minute thanks to the pre-built `phdpablo/arte:binder` base image.
   - JupyterLab opens automatically. Open a terminal and run `quarto render`, or click the **RStudio** icon in the Launcher to switch to RStudio Server.
2. **GitHub Codespaces (Full Cloud Workstation):**
   - Click the **[Open in Codespaces](https://codespaces.new/phdpablo/arte?ref=new_infra)** badge.
   - Launches a dedicated Linux Azure VM pre-configured with R 4.5.2, Python 3.12, Quarto 1.9.37, and TinyTeX.
   - Open a terminal and run `quarto preview` to inspect rendered HTML and PDF outputs side by side.

---

### Option B: 1-Click Local Docker (Recommended for Reviewers)

Requires [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed and running.

#### On Windows:
1. Navigate to the `docker/` folder and double-click **`arte.bat`** (or execute `docker\arte.bat` in Command Prompt / PowerShell).
2. An interactive menu appears:
   ```text
   =============================================================================
     ARTE 2.0 - Unified Reproducible Research Launcher
     Project: arte
   =============================================================================
     [1] Reproducibility Audit (Headless Quarto Render)
     [2] RStudio Server (Port 8787)
     [3] JupyterLab (Port 8888)
     [4] Full Dev Environment (RStudio + JupyterLab)
     [5] Stop Environment (Docker Down)
     [6] Rebuild Docker Image (Build)
     [0] Exit
   =============================================================================
   ```
3. Type `1` for an instantaneous blind audit (renders the entire book to `docs/` and exits with code 0), or `4` to launch both RStudio and JupyterLab.

#### On macOS / Linux:
Use the canonical `Makefile` from the repository root:
```bash
make docker-audit   # Headless blind audit (quarto render)
make docker-dev     # Launches dual IDE: RStudio (8787) + JupyterLab (8888)
make docker-down    # Gracefully stops all containers
```

---

### Option C: Native Host Execution (No Docker)

For researchers working directly with their machine's local runtimes:

1. **Prerequisites:**
   - [R](https://cloud.r-project.org/) (>= 4.4.0) with [`renv`](https://rstudio.github.io/renv/) installed;
   - [Python](https://www.python.org/) (>= 3.10) with `venv` support;
   - [Quarto CLI](https://quarto.org/docs/get-started/) (>= 1.9.0).
2. **Restore Dependencies:**
   ```bash
   # Restore R packages from renv.lock
   Rscript -e "renv::restore()"

   # Create and activate Python virtual environment
   python -m venv .venv
   source .venv/bin/activate    # On Windows: .venv\Scripts\activate
   pip install -r requirements.txt
   ```
3. **Compile Compendium:**
   ```bash
   quarto render
   ```
   The generated HTML site and submission PDF will be placed in `docs/` (`docs/index.html` and `docs/ARTE.pdf`).

---

## Docker Environment & Multi-Service Architecture

The ARTE 2.0 containerization architecture decouples development from publication, providing a production-grade Linux environment based on `rocker/verse:4.5.2` extended with Python 3.12, Quarto CLI 1.9.37, IRkernel, and TinyTeX 2026.

```
                              +---------------------------------------+
                              |        Docker Host (Host Machine)     |
                              |   (Workspace: c:\... or /home/...)    |
                              +---------------------------------------+
                                                  |
                      +---------------------------+---------------------------+
                      | Volume Mount (-v .:project)                           | Volume Masking
                      v                                                       v
        +---------------------------+                           +---------------------------+
        |   Container RStudio 8787  |                           |  Named Persistent Volumes |
        |   Container Jupyter  8888 |                           |  renv_cache, texlive_data |
        |   Container Audit   (CLI) |                           |  python_venv, docker/cache|
        +---------------------------+                           +---------------------------+
```

### Basic Operations: Unified Launcher (Windows) & Makefile (Unix)

To eliminate terminal friction, all Docker interactions are centralized into two native launchers:

| Action | Windows (CLI / Batch) | macOS & Linux (`Makefile`) |
| :--- | :--- | :--- |
| **Interactive Menu** | `docker\arte.bat` (or double-click) | *(Use targets below)* |
| **Headless Blind Audit** | `docker\arte.bat audit` | `make docker-audit` |
| **RStudio Server (Port 8787)** | `docker\arte.bat rstudio` | `make docker-rstudio` |
| **JupyterLab (Port 8888)** | `docker\arte.bat jupyter` | `make docker-jupyter` |
| **Dual IDE Dev Environment** | `docker\arte.bat dev` | `make docker-dev` |
| **Stop All Services** | `docker\arte.bat down` | `make docker-down` |
| **Rebuild Docker Image** | `docker\arte.bat build` | `make docker-build` |

---

### The Five Operational Modes

1. **Headless Blind Audit (`audit`):**
   Intended for peer reviewers, editorial assistants, and automated CI/CD runners. Compiles the complete manuscript from scratch without opening browsers, exporting artifacts to `docs/` and terminating with return code `0`.
2. **Dedicated RStudio Server (`rstudio`):**
   Launches RStudio Server on port `8787` (accessible at `http://127.0.0.X:8787`). Authentication is disabled for local ease (`DISABLE_AUTH=true`), mounting the workspace directly at `/home/rstudio/project`.
3. **Dedicated JupyterLab (`jupyter`):**
   Launches JupyterLab on port `8888` (accessible at `http://127.0.0.X:8888`). Both Python 3.12 and R kernels (`IRkernel`) are pre-registered, allowing interactive notebook exploration. Includes an unsandboxed preview handler for Quarto HTML rendering.
4. **Dual IDE Active Development (`dev`):**
   Orchestrates RStudio Server (8787) and JupyterLab (8888) simultaneously in the background. Authors can write structural equations in RStudio while refining data visualizations in JupyterLab without container restarts.
5. **Image Build (`build`):**
   Builds the local image `phdpablo/arte:2.0` from `docker/Dockerfile`, compiling base system libraries and pre-caching dependencies.

---

### Multi-Project Isolation & Dynamic Loopback IPs

On Windows host machines, running multiple Docker projects simultaneously often leads to `port already allocated` collisions. ARTE 2.0 solves this via **Dynamic Loopback IP Scanning**:
- The `docker\arte.bat` launcher probes loopback addresses sequentially (`127.0.0.1`, `127.0.0.2`, `127.0.0.3`...);
- It binds the container to the first free IP address on ports 8787 and 8888;
- Researchers can run two, three, or more independent ARTE compendiums concurrently on the same machine without port conflicts.

---

### Persistent Caches & Volume Masking

To ensure that containerized development is as fast and convenient as native development, ARTE 2.0 uses sophisticated persistence and masking techniques:

1. **Local IDE Cache Isolation (`docker/cache/`):**
   User settings, themes, open tabs, bash history, and IDE layouts are persisted in `docker/cache/` (`.config`, `.local`, `.rstudio`, `.R`, `.pip`, `.jupyter`, `.ipython`). Settings survive container rebuilds and never bleed into other projects.
2. **Persistent Dependency Volumes:**
   - `renv_cache` & `renv_library`: Pre-compiled R binary packages;
   - `texlive_data`: TinyTeX fonts and LaTeX styles installed during compilation;
   - `python_venv`: Container-native virtual environment (`/opt/venv`).
3. **Volume Masking for Host `.venv`:**
   Prevents host-specific virtualenv binaries (e.g., Windows `.venv` with 22,000+ files) from mounting into the Linux container, eliminating cross-platform binary corruption.

---

### Dev Containers (VS Code & GitHub Codespaces)

ARTE 2.0 includes native support for the open [Development Containers](https://containers.dev/) standard via `.devcontainer/devcontainer.json`:

1. Open the repository root in **VS Code** (with the *Dev Containers* extension installed).
2. Click **Reopen in Container** when prompted (or run `F1` > `Dev Containers: Reopen in Container`).
3. VS Code connects inside the containerized Linux environment with:
   - R and Python language servers pre-configured;
   - Quarto extension with interactive document preview;
   - Automatic Git credential forwarding and safe-directory authorization (`git config --system --add safe.directory /workspaces/arte`);
   - Ports 8787 and 8888 automatically forwarded.

---

## Compendium Anatomy & TIER Protocol 4.0

The repository is structured according to **Project TIER Protocol 4.0**, separating raw inputs from executable code and regenerable outputs, with dedicated layers for the Quarto book manuscript and AI agents:

```text
arte/
├── .agents/                        # Autonomous AI Agent Governance Layer
│   └── skills/                     # Canonical Agent Skills (arte-protocol, tier-protocol...)
├── .binder/                        # MyBinder Cloud Configuration
│   ├── Dockerfile                  # Lightweight repo layer (FROM phdpablo/arte:binder)
│   └── README.md                   # 1-click cloud usage guide
├── .devcontainer/                  # VS Code & GitHub Codespaces Dev Container
│   └── devcontainer.json           # Container development specification
├── Adm/                            # Internal Project Administration (Git-ignored)
│   ├── PLANO_ENREDO.md             # Academic narrative roadmap and editorial blueprint
│   ├── PLANO_INFRA.md              # Infrastructure engineering specification
│   ├── PLANO_CONTAINER.md          # Containerization & multi-service technical log
│   └── PLANO_SKILLS.md             # Canonical AI Agent Skills specification
├── Article/                        # Academic Manuscript Source Layer (Quarto Book)
│   ├── 00_abstract.qmd             # Abstract, metadata, and video tutorial embed
│   ├── 01_intro.qmd                # Introduction: The crisis and the implementation gap
│   ├── 02_background.qmd           # Theoretical framework, Three Acts & TIER 4.0
│   ├── 03_architecture.qmd         # ARTE 2.0 anatomy, spectrums, and deployment
│   ├── 04_empirical_demo.qmd       # Empirical demonstrations (R CFA + Python panel)
│   ├── 05_agentic_ai.qmd           # AI-assisted research and agent skill governance
│   ├── 06_conclusion.qmd           # Concluding remarks, limitations & open science agenda
│   └── references.bib              # BibTeX bibliographic database
├── Data/                           # Data Governance Layer (TIER Protocol 4.0)
│   ├── InputData/                  # Strictly IMMUTABLE Raw Data
│   │   ├── whoqol.csv              # Microdataset for Demo 1 (R CFA / 1,243 obs)
│   │   ├── diamonds.csv            # Microdataset for Demo 2 (Python / 53,940 obs)
│   │   └── Metadata/               # Codebooks and data provenance guides
│   ├── IntermediateData/           # Cleaned and processed intermediate datasets
│   └── AnalysisData/               # Analysis-ready datasets consumed by scripts
├── docker/                         # Local Containerization Layer
│   ├── Dockerfile                  # Multi-language base recipe (rocker/verse:4.5.2)
│   ├── Dockerfile.binder           # Reference recipe for phdpablo/arte:binder
│   ├── docker-compose.yml          # Multi-service orchestrator (dev, rstudio, jupyter, audit)
│   ├── arte.bat                    # Unified Windows launcher (interactive + CLI)
│   ├── entrypoint.sh               # Container permission & service dispatcher
│   ├── jupyter_server_config.py    # Unsandboxed Quarto preview configuration
│   └── cache/                      # Local persistent IDE configurations per project
├── docs/                           # Compiled Distribution Layer (quarto publish / Pages)
│   ├── index.html                  # Responsive dynamic HTML web book
│   └── ARTE.pdf                    # Editorial submission PDF (compiled via LuaLaTeX)
├── Output/                         # 100% Regenerable Results Layer (TIER Protocol 4.0)
│   ├── Results/
│   │   ├── Figures/                # Regenerable analytical figures (PNG/PDF)
│   │   └── Tables/                 # Regenerable analytical tables (CSV/LaTeX)
│   ├── DataAppendixOutput/         # Methodological roadmaps and structural diagrams
│   ├── arte-folders.jpg            # Panoramic folder anatomy visual
│   ├── roadmap1.jpg                # Capability Maturity Matrix roadmap
│   └── roadmap2.jpg                # Transit Journey adoption roadmap
├── Scripts/                        # Computational Logic Layer (TIER Protocol 4.0)
│   ├── ProcessingScripts/          # Raw data cleaning and transformation scripts
│   ├── AnalysisScripts/            # Primary analytical scripts & computational notebooks
│   │   └── demo_python.ipynb       # Python computational notebook (Demo 2: 4 Cs panel)
│   └── DataAppendixScripts/        # Modular helper functions and model specifications
│       ├── helpers.R               # Pure functional plotting and formatting functions
│       └── models.R                # Latent structural model specifications (lavaan)
├── _quarto.yml                     # Sovereign Quarto configuration & book pipeline
├── cover.jpg                       # Official ARTE 2.0 Editorial Cover
├── Makefile                        # Canonical automation interface for macOS & Linux
├── renv.lock                       # Cryptographic R package lockfile (102 packages)
└── requirements.txt                # Python environment manifest (pandas, seaborn, jupyter...)
```

---

## Polyglot Empirical Demonstrations

Chapter 4 of the manuscript (`Article/04_empirical_demo.qmd`) features two complete, self-contained empirical workflows demonstrating polyglot harmony between R and Python:

### Demo 1 (R): Smart CFA & The Dual-Audience Pattern
- **Dataset:** Real psychometric survey data (`Data/InputData/whoqol.csv`, $N = 1,243$).
- **Methodology:** Confirmatory Factor Analysis (CFA) estimated via `lavaan::cfa()` with robust maximum likelihood (MLR) and full information maximum likelihood (FIML), visualized with `semPlot`.
- **The Dual-Audience Architectural Pattern:**
  Addresses the conflict between *educational transparency* (showing pedagogical code) and *editorial cleanliness* (clean PDFs for journal submission). Using Quarto's conditional display:
  - **In Web HTML (`docs/index.html`):** Renders collapsible instructional callouts (`::: {.callout-note collapse="true"} :::` under `:::: {.content-visible unless-format="pdf"} ::::`) providing step-by-step guidance, data preparation details, and pedagogical code blocks;
  - **In Journal Submission PDF (`docs/ARTE.pdf`):** All callouts and raw code are automatically suppressed by LuaLaTeX, presenting an immaculate academic article with publication-ready tables (`@tbl-cfa-parameters`) and figures (`@fig-cfa-model`).

### Demo 2 (Python): 4 Cs Diamonds Panel via Notebook Embed
- **Dataset:** High-dimensional diamonds dataset (`Data/InputData/diamonds.csv`, $N = 53,940$).
- **Methodology:** Native Jupyter computational notebook (`Scripts/AnalysisScripts/demo_python.ipynb`) analyzing price distributions across Carat, Cut, Color, and Clarity using `pandas`, `seaborn`, and `matplotlib`.
- **Notebook Embed Architecture:**
  The Quarto manuscript executes the notebook during `pre-render` and consumes analytical elements via native notebook shortcodes:
  ```markdown
  {{< embed ../Scripts/AnalysisScripts/demo_python.ipynb#tbl-diamonds-summary >}}
  ```
  - **In Web HTML:** The 4 Cs visualizations are ingested as an interactive tabbed panel (`::: {.panel-tabset}`) allowing readers to toggle between dimensions;
  - **In Journal PDF:** The 4 visualizations are formatted into a clean 2x2 multi-panel figure grid (`::: {#fig-diamonds-panel layout-ncol=2}`).

---

## Autonomous AI Agent Layer (`.agents/skills/`)

ARTE 2.0 pioneers the operationalization of autonomous AI agents (LLMs) in computational research. While coding agents can drastically accelerate research velocity, unconstrained agents frequently violate scientific protocols by overwriting raw data, introducing undocumented global dependencies, or breaking lockfiles.

ARTE 2.0 embeds a suite of canonical **Agent Skills** in `.agents/skills/` adhering to the open AAIF specification:

| Agent Skill | Purpose & Deterministic Guardrails |
| :--- | :--- |
| **`arte-protocol`** | **The Master Coordinator:** Oversees compendium workflows, orchestrates R/Python pipelines, and triggers publication audits while enforcing strict user scope. |
| **`tier-protocol`** | **Data Governance:** Enforces Project TIER Protocol 4.0. Treats `Data/InputData/` as strictly immutable; mandates data dictionaries/codebooks; enforces output regenerability. |
| **`git-research-patterns`** | **Academic Version Control:** Enforces atomic academic commit messages, Trunk-Based Development, and pre-commit checks blocking datasets >50 MB or PII leaks. |
| **`renv-patterns`** | **Hermetic R Management:** Governs R package locking (`renv.lock`), snapshot integrity, and prevents unauthorized global `install.packages()`. |
| **`python-env-patterns`** | **Hermetic Python Management:** Manages project virtual environment (`.venv`), `requirements.txt` manifests, and Jupyter kernel bindings. |

Supported Agent Environments: **Claude Code**, **Gemini CLI**, **Google Antigravity**, **Cursor**, **Windsurf**, and **Roo Code**.

---

## Daily Authoring Workflow

Writing an empirical article with ARTE 2.0 follows a natural, iterative cycle:

1. **Ingest Raw Data:** Deposit raw, untouched empirical data into `Data/InputData/` along with metadata in `Data/InputData/Metadata/`.
2. **Write Modular Logic:**
   - Write data-cleaning scripts in `Scripts/ProcessingScripts/`;
   - Write analytical routines in `Scripts/AnalysisScripts/` (R scripts or `.ipynb` notebooks);
   - Keep reusable functions pure and functional in `Scripts/DataAppendixScripts/helpers.R`.
3. **Draft Academic Narrative:**
   - Author chapters in `Article/` (`01_intro.qmd` through `06_conclusion.qmd`);
   - Reference citations seamlessly using standard BibTeX keys from `Article/references.bib` (`@rogers2025`);
   - Connect tables and figures using Quarto cross-references (`@fig-cfa-model`, `@tbl-diamonds-summary`).
4. **Live Interactive Preview:**
   Run `quarto preview` in your terminal or IDE. Quarto starts a local live-reloading web server reflecting edits instantly.
5. **Freeze Dependencies:**
   - In R: run `renv::snapshot()` whenever new analytical packages are adopted;
   - In Python: update `requirements.txt` with new libraries.
6. **Final Verification:**
   Run `docker\arte.bat audit` (Windows) or `make docker-audit` (macOS/Linux) to verify that the compendium reproduces deterministically from scratch.

---

## Publishing & Long-Term Archiving

### 1-Command Web Deployment (`quarto publish`)
ARTE 2.0 bypasses fragile CI/CD workflows (such as heavy GitHub Actions runners that frequently break due to memory limits) in favor of simple, sovereign publishing via the Quarto CLI:

```bash
quarto publish gh-pages
```

This single command compiles the compendium and publishes the responsive web book to GitHub Pages at `https://<username>.github.io/<repo-name>/`.

### Long-Term Archiving (OSF & Zenodo)
- **Open Science Framework (OSF):** Connect your GitHub repository to an [OSF Project](https://osf.io/) to establish a permanent research record with a registered DOI.
- **Zenodo DOI Deposition:** The compendium includes configuration for automated Zenodo archiving upon creating GitHub Releases, issuing a citable software/data DOI for academic CVs and citations.

---

## Useful Commands Cheat Sheet

### Quarto CLI (Native Host)
```bash
quarto render                          # Build entire book (HTML + PDF in docs/)
quarto render --to html                # Render only the HTML web book
quarto render --to pdf                 # Render only the submission PDF
quarto preview                         # Start live interactive local preview
quarto check                           # Validate Quarto, LaTeX, Knitr & Jupyter health
```

### Docker Unified Launcher (Windows)
```cmd
docker\arte.bat audit                  # Headless blind audit (quarto render in container)
docker\arte.bat rstudio                # Start dedicated RStudio Server (Port 8787)
docker\arte.bat jupyter                # Start dedicated JupyterLab (Port 8888)
docker\arte.bat dev                    # Start Dual IDE (RStudio + JupyterLab)
docker\arte.bat down                   # Stop running containers safely
docker\arte.bat build                  # Rebuild Docker base image locally
```

### Makefile (macOS / Linux)
```bash
make render                            # Local Quarto render
make preview                           # Local Quarto live preview
make docker-audit                      # Headless Docker blind audit
make docker-rstudio                    # Launch RStudio Server in container
make docker-jupyter                    # Launch JupyterLab in container
make docker-dev                        # Launch Dual IDE development environment
make docker-down                       # Stop all Docker containers safely
```

---

## Troubleshooting & FAQ

<details>
<summary><b>1. Docker daemon is not running or command fails</b></summary>

- **Symptom:** `error during connect: This error may indicate that the docker daemon is not running.`
- **Solution:** Ensure **Docker Desktop** is open and the Docker engine indicator is green. On Linux, run `sudo systemctl start docker`.
</details>

<details>
<summary><b>2. Port 8787 or 8888 already in use</b></summary>

- **Symptom:** `Bind for 0.0.0.0:8787 failed: port is already allocated.`
- **Solution:** On Windows, the unified launcher `docker\arte.bat` automatically binds to alternative loopback addresses (`127.0.0.2`, `127.0.0.3`...). If running manual `docker-compose` commands, either stop the conflicting service via `docker\arte.bat down` or change the host port in `docker/docker-compose.yml`.
</details>

<details>
<summary><b>3. Missing R packages after rebuilding container</b></summary>

- **Symptom:** `there is no package called 'lavaan'`
- **Solution:** Open the R console inside the container or host and execute:
  ```R
  renv::restore()
  ```
  Ensure that `renv.lock` is present in the repository root.
</details>

<details>
<summary><b>4. Python kernel not detected or embed shortcode fails</b></summary>

- **Symptom:** `Jupyter kernel 'python3' not found` or `nbconvert execution failed`.
- **Solution:** Ensure the virtual environment is activated and registered:
  ```bash
  source .venv/bin/activate
  pip install -r requirements.txt
  python -m ipykernel install --user --name python3 --display-name "Python 3"
  ```
</details>

<details>
<summary><b>5. LaTeX compilation errors or missing fonts in PDF render</b></summary>

- **Symptom:** `LaTeX Error: File 'unicode-math.sty' not found` or LuaLaTeX font errors.
- **Solution:** ARTE 2.0 uses **TinyTeX 2026** with all academic packages pre-installed in the Docker image. On a native host, update TinyTeX via Quarto:
  ```bash
  quarto install tinytex --no-prompt
  ```
</details>

---

## Citation & Scholarly Works

If you use ARTE 2.0 as a template for your empirical research, please cite the foundational literature:

### Foundational Paper (The Third Act):
> Rogers, P., & Limongi, R. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - Third Act. *BAR - Brazilian Administration Review*, *22*(3), e250162.  
> DOI: [https://doi.org/10.1590/1807-7692bar2025250162](https://doi.org/10.1590/1807-7692bar2025250162)

```bibtex
@article{rogers2025,
  title   = {Open Science in Three Acts: Foundations, Practice, and Implementation - Third Act},
  author  = {Rogers, Pablo and Limongi, Ricardo},
  year    = {2025},
  journal = {BAR - Brazilian Administration Review},
  volume  = {22},
  number  = {3},
  pages   = {e250162},
  issn    = {1807-7692},
  doi     = {10.1590/1807-7692bar2025250162}
}
```

### The Three Acts Trilogy:
1. **First Act (Foundations):** Limongi, R., & Rogers, P. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - First Act. *BAR - Brazilian Administration Review*, *22*(1), e250079. [https://doi.org/10.1590/1807-7692bar2025250079](https://doi.org/10.1590/1807-7692bar2025250079)
2. **Second Act (Practice):** Limongi, R., & Rogers, P. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - Second Act. *BAR - Brazilian Administration Review*, *22*(2), e250116. [https://doi.org/10.1590/1807-7692bar2025250116](https://doi.org/10.1590/1807-7692bar2025250116)
3. **Third Act (Implementation & Template):** Rogers, P., & Limongi, R. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - Third Act. *BAR - Brazilian Administration Review*, *22*(3), e250162. [https://doi.org/10.1590/1807-7692bar2025250162](https://doi.org/10.1590/1807-7692bar2025250162)

---

## License

This project is licensed under the **Creative Commons Attribution-NonCommercial 4.0 International License (CC BY-NC 4.0)**. See the [LICENSE](LICENSE) file for complete legal text.

You are free to:
- **Share** — copy and redistribute the material in any medium or format;
- **Adapt** — remix, transform, and build upon the material.

Under the following terms:
- **Attribution** — You must give appropriate credit, provide a link to the license, and indicate if changes were made;
- **NonCommercial** — You may not use the material for commercial purposes.
