---
name: renv-patterns
description: Governs hermetic R package dependency management with renv for scientific research compendiums and Quarto projects. Enforces lockfile integrity (renv.lock), project isolation, global caching, validated snapshot protocols, and clean environment restoration without hardcoding specific analysis packages.
---

**ARTE integration:** When used in the ARTE suite, apply the [shared policy](../arte-protocol/references/shared-policy.md) for authority, domain ownership, path contexts, verification stages and reporting. Consult only the relevant specialists; generic examples do not override project decisions.

# renv Patterns for Scientific Compendiums

Hermetic R environment management engineered for reproducible scientific research, dynamic Quarto compendiums, and multi-user or AI-assisted coauthorship.

This skill records package versions and sources and supports restoration into an isolated project library. R versions, system libraries and platforms can still affect installation and results; a lockfile does not guarantee bit-for-bit equivalence. Read-only diagnosis does not authorize installation, snapshot, commits or publication.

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

### Guardrail 3: Snapshot the Verified Dependency Change
- Check package loading and the affected analysis, and render when the requested change affects document execution.
- Snapshot the intended package state after relevant checks. If an unrelated prose/LaTeX error prevents rendering, record that limitation; it need not block a verified dependency repair from being recorded.
- Inspect the lockfile diff and distinguish dependency verification from full manuscript verification. Do not claim a successful full build unless it was observed.

---

### Guardrail 4: Template Independence (No Hardcoded Packages)
This skill governs the **lifecycle mechanism**, not specific analytical libraries:
- In any repository, `renv.lock` records the packages required by its actual analyses and execution tooling. The article's demonstrations do not define dependencies for other projects.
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
   - **"The following package(s) are recorded in renv.lock but not installed":** Report missing packages; use Mode 2 (`renv::restore()`) only when restoration is requested.
   - **"The following package(s) are used in your project, but are not recorded in the lockfile":** Report unrecorded packages; use Mode 3 only when dependency changes are requested.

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
3. Validate the affected analysis and run the full build when appropriate to the requested scope:
   ```bash
   quarto render
   ```
4. Record the verified dependency state, reporting any unrelated build failure:
   ```r
   renv::snapshot(prompt = FALSE)
   ```
5. Report the script and lockfile changes. Commit them only when requested, using the academic commit format:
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
| **Snapshotting an unverified dependency change** | High | Records a package state without checking its intended behavior. | Validate package loading and affected analysis; record unrelated build failures separately. |
| **Committing `renv/library/` to Git** | High | Commits hundreds of megabytes of compiled binaries. | Ensure `.gitignore` ignores `renv/library/`. Track only `renv.lock` and `renv/activate.R`. |
| **Bypassing the Cache** | Medium | Wastes gigabytes of disk space and download time. | Enable `renv::settings$use.cache(TRUE)`. |

---

## 5. Shared policy responsibilities

Apply the [shared policy](../arte-protocol/references/shared-policy.md):
- **ENV-01:** Record package versions and sources through the existing lock mechanism; use programmatic lock updates. This is an environment rule, not CODE-01 (which concerns empirical outputs).
- **ENV-02 / ENV-05:** Preserve the selected project library, cache and other users' work.
- **COMP-01:** Verify the affected dependency/analysis and report full-build status separately.
- **COMP-02:** Document the environment used to regenerate outputs without promising platform-independent byte identity.

A requested save of a verified repair, main-branch integration and public release are distinct stages; return evidence and unresolved gaps for the applicable stage.
