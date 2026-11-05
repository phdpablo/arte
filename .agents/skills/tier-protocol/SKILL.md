---
name: tier-protocol
description: >-
  Strict replication and data governance according to Project TIER Protocol 4.0.
  Use whenever organizing research data, creating or auditing folder structures (Data/, Scripts/, Output/),
  ingesting raw data, constructing codebooks or data sources guides, writing data processing or analysis scripts,
  enforcing raw data immutability, or validating empirical pipelines for scientific reproducibility.
  Supports both Modern Dynamic Compendiums (Quarto/R Markdown) and Classic Script Pipelines (Stata/SPSS/R).
  Always trigger this skill when the user mentions TIER protocol, raw data handling, codebooks, data dictionaries,
  or asks how to structure empirical research files.
---

# Project TIER Protocol 4.0: Data Governance and Replication Standard

A comprehensive operational specification for autonomous AI agents and researchers conducting empirical research under the **Project TIER Protocol 4.0** (Teaching Integrity in Empirical Research).

This skill enforces the core principles of data immutability, directory hierarchy, metadata documentation, and computational provenance. It natively supports **two operational tracks**:
1. **The Modern Dynamic Documents Track (Quarto / R Markdown / ARTE Compendium)** — where compilation replaces the legacy Master Script;
2. **The Classic Script Pipeline Track (Stata, SPSS, Standalone R/Python Scripts + Word/LaTeX)** — where a Master Script orchestrates execution.

---

## 1. Core Principles: The Deterministic Chain of Provenance

Project TIER Protocol 4.0 mandates an unbroken, transparent, and automated computational path connecting raw input data to the published empirical findings:

```
[Raw Data Source]
       │
       ▼
Data/InputData/ (IMMUTABLE, STRICTLY READ-ONLY)
  ├── Raw data files (never modified in-place)
  └── Metadata/ (Data Sources Guide & Codebooks)
       │
       ▼ (Read exclusively by)
Scripts/ProcessingScripts/
  └── Cleans, merges, and transforms data
       │
       ▼ (Outputs exclusively to)
Data/AnalysisData/ (CLEAN, MODEL-READY DATA)
  ├── Analysis data files (.csv, .parquet)
  └── Data Appendix (Summary statistics & distributions)
       │
       ▼ (Read exclusively by)
Scripts/AnalysisScripts/ OR Dynamic Manuscript (Article/*.qmd)
  └── Estimates models, generates figures & tables
       │
       ▼ (Outputs to)
Output/Results/ (100% DISPOSABLE & REGENERABLE)
  └── Artifacts matching report 1-to-1
```

---

## 2. Directory Hierarchy Specification (TIER 4.0 Standard)

Every TIER-compliant compendium adheres to this exact folder architecture:

```
ProjectRoot/
├── README.md (or README.txt)
├── Article/ (or Paper/ / Documents/ — Modular Manuscript Directory)
│   ├── 00_abstract.qmd
│   ├── 01_intro.qmd
│   ├── references.bib
│   └── apa7ed.csl
│   [OR a monolithic Paper.docx / Report.pdf stored in ProjectRoot/]
├── Data/
│   ├── InputData/                # STRICTLY READ-ONLY raw data files
│   │   ├── Metadata/             # Documentation of origin and variables
│   │   │   ├── DataSourcesGuide.md
│   │   │   └── Codebooks/        # Dictionaries for each raw dataset
│   │   └── <raw_data_files>      # e.g., raw_survey.csv, original_panel.csv
│   ├── IntermediateData/         # (Optional) Temporary partially processed data
│   │   └── <temp_files>
│   └── AnalysisData/             # Cleaned, model-ready data
│       ├── AnalysisData.csv      # Primary analytical dataset
│       └── DataAppendix.md       # Summary stats and distributions
├── Scripts/
│   ├── ProcessingScripts/        # Transforms InputData -> AnalysisData
│   │   ├── 01_clean_survey.R
│   │   └── 02_merge_macro.R
│   ├── AnalysisScripts/          # Models AnalysisData -> Output/Results
│   │   ├── 01_descriptive_stats.R
│   │   └── 02_regressions.R
│   ├── DataAppendixScripts/      # Generates summary tables for Data Appendix
│   └── run_all.R (or master.do)  # (Classic Track only; omitted in Quarto compendiums)
└── Output/
    ├── Results/                  # Figures and tables presented in the Report
    │   ├── Figures/
    │   └── Tables/
    └── DataAppendixOutput/       # Diagnostic plots and tables for appendix
```

### The Principle of Architectural Flexibility & Modular Reporting
Project TIER Protocol 4.0 explicitly emphasizes flexibility and adaptability. While the baseline protocol envisions a single report file in the root directory, complex dynamic compendiums (such as books, Quarto projects, and multi-chapter monographs) SHOULD isolate prose and reporting assets into an dedicated manuscript directory (e.g., `Article/`, `Paper/`, or `Documents/`). Isolating sections (`00_abstract.qmd`, `01_intro.qmd`, etc.) inside `Article/` prevents repository root pollution, enforces a clean boundary between narrative text and computational pipelines, and is fully endorsed as a compliant implementation of TIER 4.0.

---

## 3. The Two-Track Execution Framework

Official Project TIER documentation explicitly recognizes that the mechanics of reproduction differ between copy-and-paste workflows and dynamic documents (*"Alternative Workflows: Copy-and-Paste versus Dynamic Documents"*). 

The agent MUST identify the active track and apply the appropriate execution model:

```mermaid
flowchart TD
    Detect["Agent Workspace Inspection"] --> Choice{"Is project a Dynamic Compendium\n(Quarto _quarto.yml or Rmd)?"}

    Choice -->|YES| DynamicTrack["Track 1: Dynamic Compendium (Modern / Quarto)\n• Sovereign Compiler: 'quarto render' ACTS AS the Master Script\n• No redundant run_all.R script is required or created\n• Metadata via YAML frontmatter and chunk options (#|)\n• Processing scripts run via pre-render hook or project pipeline\n• Output artifacts embed dynamically into manuscript"]

    Choice -->|NO| ClassicTrack["Track 2: Classic Script Pipeline (Stata / SPSS / Word)\n• Requires explicit Master Script (run_all.R or master.do)\n• Metadata via standardized ASCII comment headers\n• Processing and analysis scripts run sequentially in batch\n• Outputs export to Output/Results/ for manual/typeset inclusion"]
```

### Track 1: Dynamic Compendiums (Quarto / R Markdown / ARTE 2.0)
- **Sovereign Orchestration:** The Quarto CLI command (`quarto render`) **is** the Master Script. Executing `quarto render` parses dependencies, runs code chunks in order, validates outputs, and compiles the document in one step.
- **No Redundant Master Script:** The agent MUST NOT generate a separate `run_all.R` or `run_all.py` when a `_quarto.yml` project configuration exists. Doing so creates cognitive clutter and competing sources of truth.
- **Modern Declarative Metadata:** File and chunk metadata are defined natively using YAML frontmatter (`--- title: ... ---`) and cell options (`#| label: ...`, `#| fig-cap: ...`), completely replacing outdated ASCII comment headers.
- **Processing Execution:** Data preparation scripts in `Scripts/ProcessingScripts/` are executed via `pre-render` hooks in `_quarto.yml`, a top-level `Makefile`, or integrated into data targets.

### Track 2: Classic Script Pipelines (Stata / SPSS / Standalone Scripts + Word)
- **Explicit Master Script Required:** Compendiums in this track MUST include a single Master Script in `Scripts/` (`run_all.R`, `run_all.py`, or `master.do`) that wipes memory, sets relative paths, and executes all processing and analysis scripts sequentially.
- **Header Comment Blocks:** Standalone scripts use structured header comments:
  ```r
  # ==============================================================================
  # SCRIPT: 01_clean_survey.R
  # PURPOSE: Clean and transform raw survey data from Data/InputData/
  # INPUTS:  Data/InputData/survey_2026.csv
  # OUTPUTS: Data/AnalysisData/analysis_survey.csv
  # PROTOCOL: Project TIER 4.0 (Classic Track)
  # ==============================================================================
  ```
- **Results Export:** Analysis scripts must write figures and tables to `Output/Results/` for subsequent copy-and-paste or LaTeX inclusion in the external report.

---

## 4. Mandatory Guardrails (Inviolable Across Both Tracks)

Regardless of software or track, autonomous agents MUST strictly enforce these 12 canonical rules:

### A. Data Immutability & Hygiene
- **[DATA-01] Raw Data is Strictly Read-Only:** Files inside `Data/InputData/` MUST remain 100% untouched from the moment of acquisition. The agent is **expressly prohibited** from modifying, overwriting, renaming, appending to, or deleting any file in `Data/InputData/`. If raw data is dirty, corrupt, or misformatted, the correction MUST be performed programmatically via a script in `Scripts/ProcessingScripts/`, never by editing the input file.
- **[DATA-02] Mandatory Output Separation:** All data cleaning, filtering, reshaping, and merging scripts MUST write transformed data exclusively to `Data/AnalysisData/` (or `Data/IntermediateData/`).
- **[DATA-03] Mandatory Metadata & Codebooks:** Every dataset in `Data/InputData/` MUST have a corresponding entry in `Data/InputData/Metadata/`:
  1. *Data Sources Guide:* Identifies source institution, acquisition date, URL/DOI, query parameters, and licensing.
  2. *Codebook:* Specifies variable names, detailed definitions, units of measurement, valid ranges, and codes used for missing values.
- **[DATA-04] Open & Portable Formats:** Processed data MUST be stored in open, machine-readable, non-proprietary formats (primarily plain-text `.csv` or high-performance `.parquet`). Proprietary binary formats (Excel `.xlsx`, SPSS `.sav`, Stata `.dta`) are acceptable in `InputData/` only if received that way from the original distributor.
- **[DATA-05] Defensive Ingestion Assertions:** Processing scripts MUST start with defensive assertions verifying column names, expected row counts, and data types before executing transformations.

### B. Project & File Hygiene
- **[FILE-01] Relative Paths Only:** Never use absolute paths (e.g., `C:\Users\name\...` or `/home/user/...`). All paths in scripts MUST be relative to the project root directory using `here::here()` in R or `pathlib.Path` in Python.
- **[FILE-02] Zero Working Directory Mutations:** Never execute `setwd()` in R, `os.chdir()` in Python, or equivalent directory hops. The project root is the only legitimate working directory.
- **[FILE-03] Systematic Filenames:** File and folder names MUST:
  - Be lowercase;
  - Contain no spaces (use hyphens `-` for words, underscores `_` for prefixes/metadata);
  - Use 2-digit numerical prefixes (`01_`, `02_`) to dictate sequential execution order.

### C. Computational Determinism
- **[CODE-01] The Iron Law of No Manual Interventions:** No empirical figure, table, or number presented in a report may be edited, adjusted, or formatted by hand in external software (Word, Excel, Illustrator). Every single empirical artifact MUST flow 100% programmatically from code.
- **[CODE-02] Stochastic Determinism (Seeding):** Any routine involving pseudo-random generation (bootstrap, simulation, random splits, estimation) MUST be strictly reproducible via deterministic seeding. The specific syntactic implementation (e.g., passing a seed parameter in pure functions, setting an explicit state, or declaring a script-level seed) MUST adhere to the project's language style guidelines (e.g., `tidyverse-patterns`, `r-style-guide`, or `python-patterns`) without relying on unseeded system randomness.
- **[CODE-03] Non-Interactive Batch Execution:** Every script in `Scripts/` must execute headlessly from top to bottom without interactive dialogs, user prompts, or manual GUI intervention.
- **[COMP-02] Disposable and Regenerable Outputs:** All files in `Output/Results/` and `Output/DataAppendixOutput/` are completely disposable. Deleting the contents of `Output/` and executing the pipeline MUST regenerate identical results bit-for-bit.

---

## 5. Bundled Resources & Tooling

To ensure 100% deterministic execution and prevent hallucination, the skill bundles executable scripts, templates, and reference manuals:

```
tier-protocol/
├── scripts/
│   ├── scaffold_tier.py     # Scaffolds full TIER 4.0 hierarchy in <50ms
│   └── audit_tier.py        # Static linter auditing 100% of TIER rules
├── assets/templates/
│   ├── DataSourcesGuide.md  # Official provenance and metadata template
│   ├── Codebook_template.md # Official variable dictionary template
│   └── DataAppendix_template.md # Analytical data documentation template
└── references/
    └── tier_4_0_full_spec.md    # Excerpt of the 22 official TIER 4.0 pages
```

### Fast CLI Utilities:
- **Scaffold a Project:**
  ```bash
  # For modern dynamic compendiums (Quarto / ARTE):
  python .agents/skills/tier-protocol/scripts/scaffold_tier.py --track dynamic
  
  # For classic script pipelines (Stata / SPSS / Word):
  python .agents/skills/tier-protocol/scripts/scaffold_tier.py --track classic
  ```
- **Audit Repository Compliance (Linter):**
  ```bash
  python .agents/skills/tier-protocol/scripts/audit_tier.py --repo-dir .
  ```

---

## 6. Agent Operational Protocol

### Mode 1: Scaffolding a New Project (Init)
When initializing an empty repository, the agent SHOULD prefer running `scripts/scaffold_tier.py` rather than making individual file-creation tool calls:
1. Detect whether the project is Quarto-based (`--track dynamic`) or script-based (`--track classic`).
2. Execute `python .agents/skills/tier-protocol/scripts/scaffold_tier.py --track [dynamic|classic]`.
3. Confirm directory structure and inform the user.

### Mode 2: Ingesting New Raw Data
When raw data is introduced:
1. Move/place the unmodified original file directly into `Data/InputData/`.
2. Copy the template from `assets/templates/Codebook_template.md` into `Data/InputData/Metadata/Codebooks/Codebook_[dataset].md`.
3. Auto-populate detected columns, data types, and row counts.
4. Prompt the researcher for source provenance to update `DataSourcesGuide.md` (copied from `assets/templates/DataSourcesGuide.md`).
5. Create the corresponding boilerplate data processing script in `Scripts/ProcessingScripts/`.

### Mode 3: Auditing a Compendium for TIER 4.0 Compliance
When auditing a project:
1. Execute `python .agents/skills/tier-protocol/scripts/audit_tier.py --repo-dir .`.
2. If violations are flagged, immediately apply the remediation from the table below.
3. Perform a dry-run reproduction:
   - *If Quarto:* Run `quarto render` and confirm exit code 0.
   - *If Classic:* Run the Master Script and confirm exit code 0.

---

## 7. Common Anti-Patterns and Immediate Corrections

| Observed Anti-Pattern | Track | Severity | TIER 4.0 Violation | Required Agent Remediation |
| :--- | :--- | :--- | :--- | :--- |
| Agent edits a file directly in `Data/InputData/` | Both | **CRITICAL** | Violates [DATA-01] | Revert file to original raw state. Write an automated cleaning script in `Scripts/ProcessingScripts/`. |
| Agent generates a redundant `run_all.R` in a Quarto project | Track 1 | **HIGH** | Architectural Clash | Remove `run_all.R`. Rely on `quarto render` (or `_quarto.yml` pre-render) as the single source of truth. |
| Script contains `setwd("C:/Users/...")` | Both | **HIGH** | Violates [FILE-01] / [FILE-02] | Remove `setwd()`. Replace all file paths with `here::here(...)` or `Path(...)`. |
| Analysis script reads directly from `Data/InputData/raw.csv` | Both | **HIGH** | Violates [DATA-02] | Reroute ingestion through a processing script; ensure analysis script reads from `Data/AnalysisData/`. |
| Figure generated without saving to disk | Both | **MEDIUM** | Violates [COMP-02] | Add explicit export command (`ggsave(...)` or `plt.savefig(...)`). |
| Stochastic routine executed without deterministic seeding | Both | **HIGH** | Violates [CODE-02] | Ensure deterministic seeding according to the language style guidelines (e.g., pure function argument or explicit state). |
| Missing codebook for raw dataset in `Data/InputData/` | Both | **HIGH** | Violates [DATA-03] | Draft a codebook in `Data/InputData/Metadata/` documenting all variables. |
