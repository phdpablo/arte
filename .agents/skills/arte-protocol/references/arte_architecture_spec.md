# ARTE 2.0 Architecture & Orchestration Specification

## 1. Overview & Sovereign Compendium Principles

ARTE 2.0 (*Article Reproducibility Template and Environment*) is an open-source, polyglot (R + Python) dynamic computational research compendium. It bridges the gap between empirical data governance, dynamic narrative publishing, and autonomous AI-assisted coauthorship.

### The Ground Truth Axiom
In ARTE 2.0, the **Quarto CLI is the sovereign arbiter of truth**.
- An AI agent or human coauthor cannot certify an empirical task as complete merely through prose, logs, or unit tests.
- Completion requires non-interactive batch execution of the entire compendium returning exit code zero:
  $$\text{Task Done} \iff \text{quarto render} = 0$$

---

## 2. State Sensing: The 4 Operational Modes

The `arte-protocol` orchestrator continuously senses the state of the workspace and activates one of four distinct modes:

```mermaid
stateDiagram-v2
    [*] --> Mode1_Scaffold: Empty or incomplete folder
    Mode1_Scaffold --> Mode2_Onboarding: Scaffold complete
    [*] --> Mode2_Onboarding: Template freshly cloned
    Mode2_Onboarding --> Mode3_ActiveResearch: Metadata & environments configured
    Mode3_ActiveResearch --> Mode3_ActiveResearch: Iterative writing & empirical analysis
    Mode3_ActiveResearch --> Mode4_AuditPublication: Manuscript finished & peer review milestone
    Mode4_AuditPublication --> [*]: Release tagged & Zenodo DOI minted
```

### Mode 1: Scaffold (Project Initialization)
- **Trigger:** When starting in an empty or partially scaffolded directory.
- **Actions:** Creates the full ARTE 2.0 directory structure (`Article/`, TIER 4.0 `Data/` and `Scripts/`, `Output/Results/`, `Adm/`), writes `_quarto.yml`, `Makefile`, and canonical `.gitignore`.

### Mode 2: Onboarding (Template Customization)
- **Trigger:** When cloning the repository template (e.g. `starter` or `new_infra`).
- **Actions:** Inspects runtime tools (`quarto check`), personalizes `_quarto.yml` (title, author list, ORCIDs, abstract, CSL bibliography), and restores dependencies (`renv::restore()`, `.venv/bin/pip install -r requirements.txt`).

### Mode 3: Active Empirical Research & Writing
- **Trigger:** Day-to-day empirical data processing, econometric estimation, and manuscript composition.
- **Actions:**
  - Enforces the **Dual Audience Pattern**.
  - Routes data ingestion and codebooks to `tier-protocol`.
  - Routes atomic saves to `git-research-patterns` under Trunk-Based Development.
  - Routes dependency changes to `renv-patterns` or `python-env-patterns`.
  - Routes complex manuscript drafting and cross-references to `quarto-authoring`.

### Mode 4: Publication Audit & Closing Release
- **Trigger:** When preparing for journal submission, R&R, or camera-ready publication.
- **Actions:**
  - Executes a clean, cold build without cache (`make docker-audit` or `make render`).
  - Calls `critical-code-reviewer` for adversarial QA.
  - Calls `zenodo-publish` to calculate Zenodo Readiness Score, generate `CITATION.cff` and `.zenodo.json`.
  - Creates annotated editorial tags (`v1.0.0-submitted`, `v1.1.0-rr1`, `v2.0.0-accepted`).
  - Deploys the web compendium via `quarto publish gh-pages`.

---

## 3. The Dual Audience Pattern

Empirical papers must serve two distinct audiences simultaneously:
1. **The Journal Reviewer & Reader (PDF Output):** Demands concise, elegant, uncluttered prose formatted according to strict journal author guidelines, free from intrusive code snippets.
2. **The Open Science Community & Student (HTML Web Compendium):** Demands transparent, pedagogical, step-by-step code demonstrations and educational walk-throughs.

### Implementation Standard:
In all Quarto chapters (`Article/*.qmd`), instructional and pedagogical code demonstrations must be wrapped in conditional blocks:

```markdown
:::: {.content-visible unless-format="pdf"}
::: {.callout-note collapse="true"}
## Pedagogical Procedure & Code Demonstration (Web Only)

Explain the methodological purpose, inputs, outputs, and underlying algorithm.

```r
# Executable demonstration with eval: false or pure code inspection
library(lavaan)
fit <- cfa(model, data = dataset)
summary(fit, fit.measures = TRUE)
```
:::
::::
```

- When compiled to **HTML**, Quarto renders a sleek, collapsible callout that readers can expand.
- When compiled to **PDF**, Quarto strips the block completely, keeping the manuscript camera-ready.

---

## 4. Headless Docker Containment Protocol

To achieve **Level 3 of the Reproducibility Spectrum (Absolute Reproducibility)**, ARTE 2.0 embeds a headless Docker architecture:
- **Zero DevOps Burden:** Users interact via clean 1-command interfaces:
  - Unix / macOS: `make render`, `make docker-audit`
  - Windows: `docker/arte.bat` or `make render`
- **Docker Infrastructure Guardrail:**
  - Agents must **never** modify port configurations or rewrite `docker/Dockerfile` arbitrarily.
  - Agents must **never** run destructive prune commands (`docker system prune -a`) that wipe the compiled package cache in `docker/cache/`.

---

## 5. Satellite Skills Routing Matrix

| Task Nature | Satellite Skill Activated | Rationale |
| :--- | :--- | :--- |
| Raw data ingestion, codebooks, TIER 4.0 folders | `tier-protocol` | Enforces raw data immutability and metadata linkage. |
| Version control, TBD branches, atomic commits | `git-research-patterns` | Enforces data shield (<50MB) and academic commit types. |
| R package installation, snapshot, lockfile | `renv-patterns` | Enforces project isolation and safe snapshot after render. |
| Python venv, requirements.txt, ipykernel | `python-env-patterns` | Prevents global pip pollution and pins first-order deps. |
| Quarto cross-refs, equations, callouts, YAML | `quarto-authoring` | Provides official Posit syntax rules for Quarto. |
| Modern dplyr, native pipe `|>`, purrr | `tidyverse-patterns` | Enforces modern R data manipulation practices. |
| R function design, style, type stability | `r-style-guide` | Enforces clean functional programming in R scripts. |
| Pythonic idioms, PEP 8, pathlib, typing | `python-patterns` | Enforces idiomatic, readable Python code. |
| Pre-submission audit, edge cases, leak review | `critical-code-reviewer` | Conducts adversarial PR review prior to release. |
| Metadata generation, Zenodo score, DOI | `zenodo-publish` | Prepares repo for Zenodo deposition via GitHub webhook. |
