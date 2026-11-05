---
name: arte-protocol
description: Sovereign master orchestrator for the ARTE 2.0 executable research compendium lifecycle. Automatically senses project operational states (scaffold, onboarding, active empirical research, publication audit), routes specialized tasks to satellite skills (tier-protocol, git-research-patterns, zenodo-publish, renv-patterns, python-env-patterns, quarto-authoring, critical-code-reviewer), enforces the deterministic CI/CD cage (quarto render = 0), applies the Dual Audience pattern (unless-format="pdf"), and manages the headless 1-command Docker container interface.
---

# ARTE Protocol: Sovereign Compendium Orchestrator

The master orchestration protocol for **ARTE 2.0 (Article Reproducibility Template and Environment)**. 

ARTE 2.0 transforms an academic repository into an **executable, self-exemplifying meta-article** that compiles simultaneously to a publication-ready PDF and an interactive pedagogical web compendium.

This skill acts as the **Sovereign Maestro**: it senses the current state of the research lifecycle, enforces scientific integrity constraints, coordinates specialized satellite skills, and ensures that no empirical task is declared complete without verifiable batch compilation (`quarto render = 0`).

---

## 1. The Core Epistemological Axioms

### Axiom 1: Quarto CLI as the Sovereign Arbiter of Truth
An agent must **never** declare an empirical analysis, script modification, or manuscript revision as "completed" based solely on textual explanations, unit tests, or partial notebook executions.
- **The Ground Truth Standard:**
  $$\text{Task Certified} \iff \text{quarto render returns exit code } 0$$
- If `quarto render` fails, the agent is blocked and must fix the underlying failure before proceeding.

---

### Axiom 2: The Deterministic Cage (Anti-Hallucination Containment)
LLMs generate fluent prose and code but lack intrinsic awareness of computational provenance. The agent operates inside a bounded cage:
- **Raw Data Immutability:** Never edit or write to `Data/InputData/` directly.
- **Strict Relative Pathing:** Never use absolute paths (`C:/Users/...` or `/home/...`); all references must resolve relative to repository root via `here::here()` or relative paths.
- **Process Isolation:** Keep data processing, empirical analysis, and manuscript narrative decoupled.

---

### Axiom 3: The Dual Audience Pattern
All empirical demonstrations in manuscript chapters (`Article/*.qmd`) must satisfy two distinct audiences simultaneously:
1. **The Journal Reviewer (PDF Output):** Demands clean, elegant, standard academic prose without inline code clutter.
2. **The Open Science Community (HTML Output):** Demands full pedagogical transparency with runnable code and procedural walkthroughs.

**Mandatory Implementation Standard:**
```markdown
:::: {.content-visible unless-format="pdf"}
::: {.callout-note collapse="true"}
## Methodological Procedure & Code Demonstration (Web Only)

Explain the empirical purpose, algorithms, and interpretation.

```r
# Executable code chunk with eval: false or pure inspection
fit <- cfa(model_syntax, data = analysis_df)
summary(fit, fit.measures = TRUE)

:::
::::
```

---

## 2. State Sensing: The 4 Operational Modes

Before taking action, the agent must inspect the repository state (using `scripts/doctor_arte.py`) and operate in one of four modes:

```
[Empty/Broken Repo]   ──> MODE 1: SCAFFOLD (Folder & config initialization)
                               │
[Template Cloned]     ──> MODE 2: ONBOARDING (Metadata & environment setup)
                               │
[Research in Progress]──> MODE 3: ACTIVE RESEARCH (Empirical cycle & writing)
                               │
[Submission Ready]    ──> MODE 4: AUDIT & PUBLICATION (Freeze, score, tag & DOI)
```

---

### Mode 1: Scaffold (New Project Initialization)
Use when starting in an empty or partially scaffolded repository:
1. **Scaffold Directory Architecture:**
   - `Article/` (IMRaD modular manuscript chapters)
   - `Data/InputData/` and `Data/AnalysisData/` (TIER 4.0 data governance)
   - `Scripts/ProcessingScripts/` and `Scripts/AnalysisScripts/`
   - `Output/Results/`
   - `Adm/` (private unpoliced coauthorship sandbox)
2. **Deploy Configuration Files:**
   - Deploy `_quarto.yml`, `Makefile`, and canonical `.gitignore` (with the `.agents/` allowlist).
3. **Verify Initialization:** Run `python .agents/skills/arte-protocol/scripts/doctor_arte.py`.

---

### Mode 2: Onboarding (Template Customization)
Use when a researcher clones an existing ARTE 2.0 template (e.g. `starter` or `new_infra`):
1. **Diagnose Compendium Health:** Run `doctor_arte.py` and `quarto check`.
2. **Personalize Project Metadata:** Edit `_quarto.yml`:
   - Replace title, subtitle, author names, affiliations, and ORCIDs.
   - Configure CSL citation style and bibliography path (`Bibliography_base.bib`).
3. **Restore Language Environments:**
   - If using R: Trigger `renv-patterns` to run `renv::restore()`.
   - If using Python: Trigger `python-env-patterns` to create `.venv` and install `requirements.txt`.
4. **Compile Baseline:** Execute `quarto render` to verify clean initial compilation.

---

### Mode 3: Active Empirical Research & Writing (Daily Workflow)
Use during data ingestion, econometric estimation, and manuscript composition:
1. **Enforce Two-Track Data Ingestion:**
   - Trigger `tier-protocol` when adding new raw datasets. Verify codebook and `DataSourcesGuide.md`.
2. **Polyglot Execution:**
   - When writing R: Trigger `tidyverse-patterns` (native pipe `|>`, modern dplyr) and `r-style-guide`.
   - When writing Python: Trigger `python-patterns` (PEP 8, type hints, pathlib).
3. **Manuscript Composition:**
   - Trigger `quarto-authoring` for cross-references, equations, and sub-figures.
   - Enforce the **Dual Audience Pattern** on all pedagogical chunks.
4. **Trunk-Based Save Points:**
   - After each verified increment, trigger `git-research-patterns` to verify data shield (<50MB) and commit with academic conventional commit messages (`data`, `model`, `text`, `fig`, `tab`, `lit`, `infra`).

---

### Mode 4: Publication Audit & Closing Release
Use when freezing the compendium for peer-review submission, revision, or final acceptance:
1. **Adversarial Code Review:**
   - Trigger `critical-code-reviewer` to audit scripts and notebooks for numerical edge cases, leaked absolute paths, or unhandled exceptions.
2. **Cold Headless Build:**
   - Execute cold non-cached compilation:
     - Linux / macOS: `make docker-audit` or `make render`
     - Windows: `docker/arte.bat` (option 1: Audit) or `make render`
   - Verify that `Output/ARTE.pdf` and `docs/index.html` compile with exit code 0.
3. **Snapshot Dependencies:**
   - Freeze R state via `renv-patterns` (`renv::snapshot()`).
   - Freeze Python state via `python-env-patterns` (ensure `requirements.txt` has only 1st-order deps).
4. **Zenodo Readiness & DOI Minting:**
   - Trigger `zenodo-publish` in `audit` mode to score readiness (target: 100%).
   - Trigger `zenodo-publish` in `metadata` mode to generate/verify `CITATION.cff` and `.zenodo.json`.
5. **Editorial Tagging:**
   - Trigger `git-research-patterns` to create the annotated milestone release tag:
     ```bash
     git tag -a v1.0.0-submitted -m "Initial submission to journal"
     # Or for final camera-ready version:
     git tag -a v2.0.0-accepted -m "Accepted camera-ready release - Zenodo DOI trigger"
     git push origin --tags
     ```
6. **Web Publication:** Deploy to GitHub Pages via `quarto publish gh-pages`.

---

## 3. Declarative Routing Table to Satellite Skills

When handling specific user requests, the `arte-protocol` directs execution to the appropriate satellite skill:

| User Request / Task | Delegate To Skill | Key Mandate |
| :--- | :--- | :--- |
| Ingest raw data, create codebook, organize TIER folders | [**`tier-protocol`**](file:///c:/Github/arte/.agents/skills/tier-protocol/SKILL.md) | Enforce immutability of `Data/InputData/`. |
| Stage changes, check file size, academic commit, tags | [**`git-research-patterns`**](file:///c:/Github/arte/.agents/skills/git-research-patterns/SKILL.md) | Block files >50MB; enforce TBD on `main`. |
| Manage R packages, renv.lock, restore, snapshot | [**`renv-patterns`**](file:///c:/Github/arte/.agents/skills/renv-patterns/SKILL.md) | Never put `install.packages()` in `.qmd`. |
| Manage Python virtualenv, requirements.txt, kernel | [**`python-env-patterns`**](file:///c:/Github/arte/.agents/skills/python-env-patterns/SKILL.md) | Ban global pip; pin 1st-order deps only. |
| Quarto cross-refs, math, YAML, callout syntax | [**`quarto-authoring`**](file:///c:/Github/arte/.agents/skills/quarto-authoring/SKILL.md) | Follow official Posit Quarto guidelines. |
| Write or refactor R data manipulation code | [**`tidyverse-patterns`**](file:///c:/Github/arte/.agents/skills/tidyverse-patterns/SKILL.md) | Use native pipe `|>`, dplyr 1.1+, purrr. |
| Design clean R functions and scripts | [**`r-style-guide`**](file:///c:/Github/arte/.agents/skills/r-style-guide/SKILL.md) | Enforce type stability and pure functions. |
| Write or review Python analytical code | [**`python-patterns`**](file:///c:/Github/arte/.agents/skills/python-patterns/SKILL.md) | Enforce PEP 8, pathlib, and typing hints. |
| Conduct pre-submission code review and QA | [**`critical-code-reviewer`**](file:///c:/Github/arte/.agents/skills/critical-code-reviewer/SKILL.md) | Ruthlessly identify flaws and leaks. |
| Audit Zenodo readiness, generate CFF, mint DOI | [**`zenodo-publish`**](file:///c:/Github/arte/.agents/skills/zenodo-publish/SKILL.md) | Score readiness and configure webhook. |

---

## 4. Headless Docker Protocol & Infrastructure Guardrails

ARTE 2.0 embeds Docker to deliver **Level 3 Reproducibility (Absolute Reproducibility)** without imposing DevOps friction on researchers.

### The 1-Command Interfaces:
- **Unix / macOS / Linux:** `make render` (compiles full compendium), `make docker-audit` (runs cold audit in container).
- **Windows:** `docker/arte.bat` (interactive menu with options for Audit, RStudio, Jupyter, and Dev) or `make render`.

### Infrastructure Shield Rules:
1. **Never alter port mappings** arbitrarily.
2. **Never modify `docker/Dockerfile`** without explicit user consent.
3. **STRICT PROHIBITION against destructive commands:** Never execute `docker system prune -a` or commands that wipe the persistent package cache in `docker/cache/`.

---

## 5. Matrix of Anti-Patterns & Remediations

| Anti-Pattern | Severity | Why it Fails | Required Remediation |
| :--- | :---: | :--- | :--- |
| **Claiming "Task Done" without Render** | Critical | Code may fail in batch compilation or CI/CD. | Always execute `quarto render` and verify exit code `0`. |
| **Monolithic Single-File Manuscript** | High | Clutters context window; impedes modular review. | Keep chapters decoupled in `Article/*.qmd`. |
| **Hardcoded Absolute Local Paths** | Critical | Breaks execution on collaborator machine / Docker. | Enforce relative paths via project root. |
| **Modifying Files in `Data/InputData/`** | Critical | Destroys raw data provenance. | Read-only input data; write to `Data/AnalysisData/`. |
| **Putting Visible Code in Submission PDF** | Medium | Violates journal guidelines. | Wrap pedagogical chunks in `unless-format="pdf"`. |
| **Bypassing Satellite Skills** | Medium | Re-invents inconsistent git, env, or data practices. | Delegate to specialized satellite skills. |

---

## 6. Diagnostic Tooling Reference

The skill includes the automated health inspector located at:
[`scripts/doctor_arte.py`](file:///c:/Github/arte/.agents/skills/arte-protocol/scripts/doctor_arte.py)

Run anytime to inspect compendium health:
```bash
python .agents/skills/arte-protocol/scripts/doctor_arte.py
```
