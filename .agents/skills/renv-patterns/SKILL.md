---
name: renv-patterns
description: Governs hermetic R package dependency management with renv for scientific research compendiums and Quarto projects. Enforces lockfile integrity (renv.lock), project isolation, global caching, safe snapshot-after-render protocols, and clean environment restoration without hardcoding specific analysis packages.
---

# renv Patterns for Scientific Compendiums

Hermetic R environment management engineered for reproducible scientific research, dynamic Quarto compendiums, and multi-user or AI-assisted coauthorship.

This skill guarantees **Level 2 of the Reproducibility Spectrum (Adequate Reproducibility)**: bit-for-bit restoration of identical package versions across different machines without requiring containerization.

---

## 1. When to Use This Skill

Activate this skill whenever:
- Initializing or restoring an R package environment for an empirical research project.
- Diagnosing environment health, library desynchronization, or missing packages (`renv::status()`).
- Adding, upgrading, or removing an R package used in data processing or analysis.
- Freezing an updated dependency lockfile (`renv.lock`) after verified empirical execution.
- Restoring a project's exact R packages on a collaborator's machine or fresh clone (`renv::restore()`).
- Configuring package cache sharing between local host environments and Docker containers.

---

## 2. Core Scientific Guardrails

### Guardrail 1: The Sacred Lockfile (`renv.lock`)
The `renv.lock` file is the machine-readable ground truth of all R dependencies, exact version strings, and repository sources (CRAN, Bioconductor, or GitHub).
- The lockfile must be committed to Git.
- An agent must **never** manually edit `renv.lock` with a text editor; all updates must occur programmatically through `renv::snapshot()`.

---

### Guardrail 2: The Iron Rule of Scripts (Never `install.packages()` in Narrative)
- **STRICT PROHIBITION:** Never include `install.packages()`, `devtools::install_github()`, or `renv::install()` inside Quarto documents (`.qmd`), R Markdown (`.Rmd`), or analysis scripts (`Scripts/`).
- *Why:* Including installation commands in executable documents causes `quarto render` to hang, triggers unverified network calls during batch compilation, and breaks offline reproducibility.
- *Remediation:* Package installation must occur exclusively via interactive console commands or pre-flight setup routines.

---

### Guardrail 3: Safe Snapshot Protocol (Render Before Snapshot)
A snapshot must **never** be taken on an untested or broken environment.
- The agent must enforce the sequence:
  $$\text{Install package in session} \longrightarrow \text{Execute analysis script} \longrightarrow \text{quarto render = 0} \longrightarrow \text{renv::snapshot()}$$
- If `quarto render` fails, the lockfile must NOT be updated.

---

### Guardrail 4: Template Independence (No Hardcoded Packages)
This skill governs the **lifecycle mechanism**, not specific analytical libraries:
- In a demonstration repository (like the ARTE meta-article), `renv.lock` tracks the demonstration packages (`lavaan`, `tidyverse`, etc.).
- In a clean starter repository (`starter` branch), `renv.lock` starts minimal or bare.
- The agent must never assume or force specific analytical packages upon a new project.

---

### Guardrail 5: Network Timeout & Cache Efficiency
Compiling R packages from source on Linux/macOS or slow connections often exceeds default network timeouts:
- Set `options(timeout = 600)` before executing large restorations.
- Utilize the global package cache (`~/.cache/R/renv` on Linux, `~/AppData/Local/R/cache/R/renv` on Windows) to avoid duplicating binary packages across multiple research projects.

---

## 3. Operational Modes

### Mode 1: Status & Diagnostics
Use when onboarding to an existing repository or investigating compilation failures:
1. Run diagnostic status in R:
   ```r
   renv::status()
   ```
2. Interpret outcomes:
   - **"No issues found":** The local library matches `renv.lock` perfectly. Proceed with analysis.
   - **"The following package(s) are recorded in renv.lock but not installed":** Missing packages detected. Execute Mode 2 (`renv::restore()`).
   - **"The following package(s) are used in your project, but are not recorded in the lockfile":** New packages detected in scripts. Execute Mode 3.

---

### Mode 2: Clean Environment Restoration
Use when cloning the compendium onto a new machine or resetting a corrupted library:
1. Ensure connection timeout is generous:
   ```r
   options(timeout = 600)
   ```
2. Restore exact pinned versions from `renv.lock`:
   ```r
   renv::restore(prompt = FALSE)
   ```
3. If a package fails to compile from source, diagnose whether system build tools (Rtools on Windows, `build-essential` on Linux) or missing C/Fortran libraries are required before re-attempting.

---

### Mode 3: Adding or Upgrading a Package
Use when an empirical method requires a new R library:
1. Install the package in the project-local library:
   ```r
   renv::install("package_name")
   # Or from GitHub:
   renv::install("author/repo@tag")
   ```
2. Insert library loading in the appropriate script:
   ```r
   library(package_name)
   ```
3. Run the complete build check to ensure no regressions:
   ```bash
   quarto render
   ```
4. Only upon successful compilation (exit code 0), record the new state into the lockfile:
   ```r
   renv::snapshot(prompt = FALSE)
   ```
5. Commit both the script change and `renv.lock` using the academic commit format:
   ```bash
   git add renv.lock Scripts/AnalysisScripts/01_analysis.R
   git commit -m "infra(renv): record package_name version X.Y in renv.lock"
   ```

---

### Mode 4: Initializing a Clean Starter Project
Use when initializing a brand new research paper from scratch:
1. Initialize a clean, bare `renv` environment:
   ```r
   renv::init(bare = TRUE, restart = FALSE)
   ```
2. Verify that `.Rprofile` contains the conditional activation hook:
   ```r
   if (file.exists("renv/activate.R")) {
     source("renv/activate.R")
   }
   ```
3. Verify `.gitignore` ignores project-local libraries while tracking the activation script:
   - Tracked: `renv.lock`, `renv/activate.R`, `renv/settings.json`, `.Rprofile`
   - Ignored: `renv/library/`, `renv/staging/`, `renv/local/`

---

## 4. Matrix of Anti-Patterns & Remediations

| Anti-Pattern | Severity | Why it Fails | Required Remediation |
| :--- | :---: | :--- | :--- |
| **`install.packages()` inside `.qmd`** | Critical | Breaks non-interactive compilation; hangs rendering. | Remove command from `.qmd`. Install via console, then snapshot. |
| **Manual Editing of `renv.lock`** | High | Corrupts JSON hash, schema, or dependency graph. | Revert lockfile. Use `renv::install()` followed by `renv::snapshot()`. |
| **Snapshotting on Broken Code** | Critical | Commits broken dependency state to Git. | Always enforce `quarto render = 0` before running `renv::snapshot()`. |
| **Committing `renv/library/` to Git** | High | Commits hundreds of megabytes of compiled binaries. | Ensure `.gitignore` ignores `renv/library/`. Track only `renv.lock` and `renv/activate.R`. |
| **Bypassing the Cache** | Medium | Wastes gigabytes of disk space and download time. | Enable `renv::settings$use.cache(TRUE)`. |

---

## 5. Guardrail Matrix Mapping

This skill strictly enforces the following guardrails from [`Adm/GUARDRAILS_MATRIX.md`](file:///c:/Github/arte/Adm/GUARDRAILS_MATRIX.md):
- **[ENV-01]** Package Snapshot Freezing (strict synchronization between code and `renv.lock`).
- **[CODE-01]** No Manual Code Adjustments (prohibits editing lockfile by hand).
- **[COMP-01]** Sovereign Build Command (`quarto render = 0` is prerequisite to snapshot).
- **[COMP-02]** Regenerable Outputs (guarantees package state can be reproduced bit-for-bit).
