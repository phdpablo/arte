---
name: tier-protocol
description: >-
  Strict replication and data governance according to Project TIER Protocol 4.0.
  Use whenever organizing research data, creating or auditing folder structures (Data/, Scripts/, Output/),
  ingesting raw data, constructing codebooks or data sources guides, writing data processing or analysis scripts,
  enforcing raw data immutability, or validating empirical pipelines for scientific reproducibility.
  Supports both Modern Dynamic Compendiums (Quarto/R Markdown) and Classic Script Pipelines (Stata/SPSS/R).
  Apply this skill when the user mentions TIER protocol, raw data handling, codebooks, data dictionaries,
  or asks how to structure empirical research files.
---

**ARTE integration:** When used in the ARTE suite, apply the [shared policy](../arte-protocol/references/shared-policy.md) for authority, domain ownership, path contexts, verification stages and reporting. Consult only the relevant specialists; generic examples do not override project decisions.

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
       ▼ (Typical preparation path; see DATA-02 for unmodified inputs)
Scripts/ProcessingScripts/
  └── Cleans, merges, and transforms data
       │
       ▼ (Outputs exclusively to)
Data/AnalysisData/ (CLEAN, MODEL-READY DATA)
  ├── Analysis data files (.csv, .parquet)
  └── Data Appendix (Summary statistics & distributions)
       │
       ▼ (Typical preparation path; see DATA-02 for unmodified inputs)
Scripts/AnalysisScripts/ OR Dynamic Manuscript (Article/*.qmd)
  └── Estimates models, generates figures & tables
       │
       ▼ (Outputs to)
Output/Results/ (100% DISPOSABLE & REGENERABLE)
  └── Artifacts matching report 1-to-1
```

---

## 2. Directory Hierarchy Specification (TIER 4.0 Standard)

ARTE uses the following TIER-oriented layout. Preserve an existing equivalent structure; these folder names are project conventions, not universal TIER requirements:

```
ProjectRoot/
├── README.md (or README.txt)
├── Article/ (or Paper/ / Documents/ — Modular Manuscript Directory)
│   ├── 00_abstract.qmd
│   ├── 01_intro.qmd
│   ├── references.bib
│   └── Citation/                 # Pre-installed CSL styles (apa7th.csl, ABNT.csl, etc.)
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

The filenames and domain-specific data in the tree and code snippets are illustrative. Preserve the project's selected language, data types and methods; these examples do not require survey data, regression or numerical modeling.

### The Principle of Architectural Flexibility & Modular Reporting
Project TIER Protocol 4.0 explicitly emphasizes flexibility and adaptability. While the baseline protocol envisions a single report file in the root directory, complex dynamic compendiums (such as books, Quarto projects, and multi-chapter monographs) SHOULD isolate prose and reporting assets into an dedicated manuscript directory (e.g., `Article/`, `Paper/`, or `Documents/`). Isolating sections (`00_abstract.qmd`, `01_intro.qmd`, etc.) inside `Article/` prevents repository root pollution, enforces a clean boundary between narrative text and computational pipelines, and is fully endorsed as a compliant implementation of TIER 4.0.

---

## 3. The Two-Track Execution Framework

Official Project TIER documentation explicitly recognizes that the mechanics of reproduction differ between copy-and-paste workflows and dynamic documents (*"Alternative Workflows: Copy-and-Paste versus Dynamic Documents"*). 

The agent MUST identify the active track and apply the appropriate execution model:

```mermaid
flowchart TD
    Detect["Agent Workspace Inspection"] --> Choice{"Is project a Dynamic Compendium\n(Quarto, Rmd, or Jupyter notebook workflow)?"}

    Choice -->|YES| DynamicTrack["Track 1: Dynamic Compendium (Modern / Quarto)\n• Use the documented Quarto/R Markdown/Jupyter executor\n• No redundant run_all.R script is required or created\n• Metadata via YAML frontmatter and chunk options (#|)\n• Processing scripts run via pre-render hook or project pipeline\n• Output artifacts embed dynamically into manuscript"]

    Choice -->|NO| ClassicTrack["Track 2: Classic Script Pipeline (Stata / SPSS / Word)\n• Requires explicit Master Script (run_all.R or master.do)\n• Metadata via standardized ASCII comment headers\n• Processing and analysis scripts run sequentially in batch\n• Outputs export to Output/Results/ for manual/typeset inclusion"]
```

### Track 1: Dynamic Compendiums (Quarto / R Markdown / ARTE 2.0)
- **Documented Orchestration:** In a Quarto project, `quarto render` is the publication entry point, with execution determined by the configured engine, hooks, cache and freeze settings. R Markdown and standalone Jupyter workflows use their documented executor. No successful command alone certifies scientific validity.
- **No Redundant Master Script:** The agent MUST NOT generate a separate `run_all.R` or `run_all.py` when a `_quarto.yml` project configuration exists. Doing so creates cognitive clutter and competing sources of truth.
- **Modern Declarative Metadata:** File and chunk metadata are defined natively using YAML frontmatter (`--- title: ... ---`) and cell options (`#| label: ...`, `#| fig-cap: ...`), completely replacing outdated ASCII comment headers.
- **Processing Execution:** Data preparation scripts in `Scripts/ProcessingScripts/` are executed via `pre-render` hooks in `_quarto.yml`, a top-level `Makefile`, or integrated into data targets.

### Track 2: Classic Script Pipelines (Stata / SPSS / Standalone Scripts + Word)
- **Explicit Master Script Required:** Compendiums in this track MUST include a single Master Script in `Scripts/` (`run_all.R`, `run_all.py`, `master.do`, or equivalent in the selected language) that executes processing and analysis in order. Preserve existing entry points and user session state.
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
- **[DATA-01] Raw Data is Strictly Read-Only:** Files inside `Data/InputData/` MUST remain 100% untouched from the moment of acquisition. The agent must preserve original data files. Documentation under `Data/InputData/Metadata/` may be created or updated as requested; this exception does not permit changes to raw datasets. If raw data is dirty, corrupt, or misformatted, the correction MUST be performed programmatically via a script in `Scripts/ProcessingScripts/`, never by editing the input file.
- **[DATA-02] Mandatory Output Separation:** All data cleaning, filtering, reshaping, and merging scripts MUST write transformed data exclusively to `Data/AnalysisData/` (or `Data/IntermediateData/`).
- **[DATA-03] Mandatory Metadata & Codebooks:** Every dataset in `Data/InputData/` MUST have a corresponding entry in `Data/InputData/Metadata/`:
  1. *Data Sources Guide:* Identifies source institution, acquisition date, URL/DOI, query parameters, and licensing.
  2. *Codebook:* Specifies variable names, detailed definitions, units of measurement, valid ranges, and codes used for missing values.
- **[DATA-04] Open & Portable Formats:** Processed data MUST be stored in open, machine-readable, non-proprietary formats (primarily plain-text `.csv` or high-performance `.parquet`). Proprietary binary formats (Excel `.xlsx`, SPSS `.sav`, Stata `.dta`) are acceptable in `InputData/` only if received that way from the original distributor.
- **[DATA-05] Defensive Ingestion Assertions:** Processing scripts MUST start with defensive assertions verifying column names, expected row counts, and data types before executing transformations.

### B. Project & File Hygiene
- **[FILE-01] Portable Path Contexts:** Resolve analytical input/output paths from the configured project root using `here::here()` or `pathlib`. Follow source-relative rules for document/skill resources and preserve legitimate infrastructure/temporary paths as defined in the shared policy.
- **[FILE-02] Execution Directory:** Avoid global working-directory mutations inside analytical code. Respect the configured execution root; explicit shell working directories and isolated temporary tests are valid.
- **[FILE-03] Systematic Filenames:** File and folder names MUST:
  - Preserve established directory names, including `Data/`, `InputData/` and `Scripts/`;
  - Prefer readable, portable new filenames without spaces;
  - Use numerical prefixes where a sequential workflow benefits from them; do not rename existing files just to enforce a naming preference.

### C. Computational Determinism
- **[CODE-01] The Iron Law of No Manual Interventions:** No empirical figure, table, or number presented in a report may be edited, adjusted, or formatted by hand in external software (Word, Excel, Illustrator). Every single empirical artifact MUST flow 100% programmatically from code.
- **[CODE-02] Stochastic Determinism (Seeding):** Any routine involving pseudo-random generation (bootstrap, simulation, random splits, estimation) MUST be strictly reproducible via deterministic seeding. The specific syntactic implementation (e.g., passing a seed parameter in pure functions, setting an explicit state, or declaring a script-level seed) MUST adhere to the project's language style guidelines (e.g., `tidyverse-patterns`, `r-style-guide`, or `python-patterns`) without relying on unseeded system randomness.
- **[CODE-03] Non-Interactive Batch Execution:** Every script in `Scripts/` must execute headlessly from top to bottom without interactive dialogs, user prompts, or manual GUI intervention.
- **[COMP-02] Disposable and Regenerable Outputs:** Generated analytical artifacts should be regenerable by the documented pipeline. Preserve authored assets and documentation in `Output/`; do not delete the directory as a test. Compare outputs using appropriate numerical/visual tolerances; byte identity requires additional controls and evidence.

---

## 5. Bundled Resources & Tooling

The skill bundles scripts, templates and references supporting the workflow. They provide bounded checks and do not certify scientific validity or all TIER requirements:

```
tier-protocol/
├── scripts/
│   ├── scaffold_tier.py     # Creates missing folders/templates while preserving existing files
│   └── audit_tier.py        # Limited static checks of paths, writes and metadata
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
  python .agents/skills/tier-protocol/scripts/scaffold_tier.py --track classic --language python
  ```
- **Audit Repository Compliance (Linter):**
  ```bash
  python .agents/skills/tier-protocol/scripts/audit_tier.py --repo-dir .
  ```

---

## 6. Agent Operational Protocol

### Mode 1: Scaffolding a New Project (Init)
When initializing an empty repository, the agent SHOULD prefer running `scripts/scaffold_tier.py` rather than making individual file-creation tool calls:
1. Inspect the existing Quarto/R Markdown/Jupyter workflow (`--track dynamic`) or standalone pipeline (`--track classic`). A notebook alone does not imply R.
2. Create only missing structure when requested. For classic projects supply `--language r|python|stata|spss`; preserve existing entry points.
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
2. Report findings, coverage limits and proposed remediations. An audit-only request does not authorize corrections. Exit 0 means the implemented checks passed; 1 indicates findings; 2 indicates incomplete coverage/documentation.
3. Execute the pipeline only if reproduction is requested or needed within the authorized task. Report the observed command and exit status separately from scientific interpretation.

---

## 7. Common Anti-Patterns and Immediate Corrections

| Observed Anti-Pattern | Track | Severity | TIER 4.0 Violation | Required Agent Remediation |
| :--- | :--- | :--- | :--- | :--- |
| Agent edits a file directly in `Data/InputData/` | Both | **CRITICAL** | Violates [DATA-01] | Preserve evidence and recover only the accidental change after establishing the original source. Write an automated cleaning script in `Scripts/ProcessingScripts/`. |
| Agent generates a redundant `run_all.R` in a Quarto project | Track 1 | **HIGH** | Architectural Clash | Inspect whether the script is used; avoid creating a competing entry point. Do not delete existing orchestration without checking its callers. |
| Script contains `setwd("C:/Users/...")` | Both | **HIGH** | Violates [FILE-01] / [FILE-02] | Remove `setwd()`. Replace all file paths with `here::here(...)` or `Path(...)`. |
| Analysis bypasses required data preparation | Both | **HIGH** | Provenance gap | Consume documented derived data when transformations are required. Read-only analysis of unmodified input is valid when no preparation is needed; do not create a redundant copy just to change its directory. |
| Figure generated without saving to disk | Both | **MEDIUM** | Violates [COMP-02] | Add explicit export command (`ggsave(...)` or `plt.savefig(...)`). |
| Stochastic routine executed without deterministic seeding | Both | **HIGH** | Violates [CODE-02] | Ensure deterministic seeding according to the language style guidelines (e.g., pure function argument or explicit state). |
| Missing codebook for raw dataset in `Data/InputData/` | Both | **HIGH** | Violates [DATA-03] | Draft a codebook in `Data/InputData/Metadata/` documenting all variables. |
