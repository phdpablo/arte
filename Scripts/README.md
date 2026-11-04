# Scripts Folder

## Overview

The `Scripts` folder holds all computational scripts for data processing, analysis, and result generation. Scripts are organized into subfolders according to workflow stage and function, following the **TIER Protocol 4.0**. Proper organization and documentation here are essential for computational reproducibility and verification across languages.

## Directory Structure

1. **ProcessingScripts/**
   - **Purpose:** Scripts for initial ingestion, cleaning, and preprocessing of raw data.
   - **Workflow:** Reads raw data from `Data/InputData/` and writes clean, analysis-ready datasets to `Data/AnalysisData/` (or intermediate states to `Data/IntermediateData/`). Raw data files are never modified in-place.
2. **AnalysisScripts/**
   - **Purpose:** Scripts that execute statistical estimations, econometric models, and data visualizations.
   - **Workflow:** Reads processed data from `Data/AnalysisData/` and generates final analytical outputs (figures, tables, model summaries) saved in `Output/Results/`.
3. **DataAppendixScripts/**
   - **Purpose:** Scripts that produce metadata, codebooks, and descriptive data summaries for the Data Appendix.
   - **Workflow:** Automates documentation of variables, missing data patterns, and transformation histories.

## Core Guidelines

- **Functional Programming Paradigm:** Structure computational logic using pure functions, explicit inputs and outputs, and immutable data handling. Avoid modifying variables in global state.
- **Modularity:** Separate distinct analytical steps into dedicated script files. Avoid monolithic multi-stage scripts.
- **Relative Path Resolution:** Always use project-relative paths (e.g., `Data/InputData/raw_data.csv`). Never hardcode operating-system-dependent absolute paths.
- **Language-Specific Style Guides:**
  - **R Code:** Follow the [Tidyverse Style Guide](https://style.tidyverse.org/) (enforced with `styler` or `lintr`).
  - **Python Code:** Follow [PEP 8](https://peps.python.org/pep-0008/) (enforced with formatters such as `ruff` or `black`).

## Additional Resources

For detailed instructions on script curation, see the [TIER Protocol 4.0 Scripts Guidelines](https://www.projecttier.org/tier-protocol/protocol-4-0/root/scripts/).
