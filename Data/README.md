# Data Folder

## Overview

The `Data` folder holds all datasets for the research project. Organized in strict compliance with the **TIER Protocol 4.0**, it enforces a clear, auditable separation between raw inputs, intermediate states, and analysis-ready data across three dedicated subfolders.

## Directory Structure

1. **InputData/**
   - **Purpose:** Stores original, unedited raw data files as collected or received.
   - **Immutability Rule:** Files in this directory are **strictly read-only**. They must never be edited, overwritten, or cleaned in-place.
   - **Metadata:** Includes documentation of data provenance, variable codebooks, and licensing/access terms.
2. **IntermediateData/**
   - **Purpose:** Stores transient or checkpoint datasets generated during multistage data processing pipelines (e.g., intermediate joins, raw web-scraped dumps, temporary reconciliations).
3. **AnalysisData/**
   - **Purpose:** Stores the final, analysis-ready datasets resulting from the processing scripts. All analytical and modeling routines must read from this folder.
   - **Data Appendix:** Accompanied by data dictionaries and transformation logs describing variables and constructed measures.

## Core Guidelines

- **Immutability of Raw Inputs:** All preprocessing scripts must read from `InputData/` and write outputs exclusively to `IntermediateData/` or `AnalysisData/`.
- **Open Formats:** Whenever possible, store data in non-proprietary open formats (`.csv`, `.tsv`, `.parquet`) alongside explicit encoding standards (UTF-8).
- **Naming Conventions:** Use clear, consistent filenames in snake_case (e.g., `survey_wave1_clean.csv`).
- **Style Standards:**
  - **R:** [Tidyverse Style Guide](https://style.tidyverse.org/).
  - **Python:** [PEP 8](https://peps.python.org/pep-0008/).

## Additional Resources

Consult the [TIER Protocol 4.0 Data Directory Guidelines](https://www.projecttier.org/tier-protocol/protocol-4.0/root/data/).
