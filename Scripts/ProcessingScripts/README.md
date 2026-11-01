# ProcessingScripts Folder

## Overview

The `ProcessingScripts` folder holds all scripts dedicated to initial ingestion, cleaning, harmonization, and preprocessing of raw data files. These scripts read raw files from `Data/InputData/` and write clean, structured datasets to `Data/AnalysisData/` (or intermediate states to `Data/IntermediateData/`).

## Contents and Naming Conventions

- **Processing Scripts:** Focused on data cleaning, merging, filtering, variable recoding, and imputation.
- **File Naming:** Use clear, snake_case descriptive filenames:
  - Examples for R: `import_survey.R`, `clean_financial_data.R`, `merge_sources.R`.
  - Examples for Python: `import_survey.py`, `clean_financial_data.py`, `merge_sources.py`.

## Core Guidelines

- **Raw Data Imutability:** Scripts must treat all files in `Data/InputData/` as read-only. Never modify, overwrite, or delete raw input data.
- **Traceability:** Document every step of data loss or sample reduction (e.g., number of observations excluded due to missingness, filtering criteria, outlier cutoffs).
- **Functional Paradigm:** Structure processing logic as pure functions or pipeline chains (`|>` in R, `.pipe()` in Pandas).
- **Style Standards:**
  - **R:** [Tidyverse Style Guide](https://style.tidyverse.org/).
  - **Python:** [PEP 8](https://peps.python.org/pep-0008/).

## Additional Resources

Consult the [TIER Protocol 4.0 ProcessingScripts Guidelines](https://www.projecttier.org/tier-protocol/protocol-4-0/root/scripts/processing/).
