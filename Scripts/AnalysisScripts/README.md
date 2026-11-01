# AnalysisScripts Folder

## Overview

The `AnalysisScripts` folder contains all scripts and computational notebooks dedicated to data analysis, model estimation, and result generation. These scripts read analysis-ready datasets from `Data/AnalysisData/` and produce reproducible tables, figures, and statistical objects stored in `Output/Results/`.

## Contents and Naming Conventions

- **Analysis Scripts:** Each script should address a specific analytical objective (e.g., hypothesis tests, regressions, structural equation models, diagnostic charts).
- **File Naming:** Use clear, snake_case descriptive filenames indicating the analytical task:
  - Examples for R: `cfa_estimation.R`, `hypothesis_tests.R`, `data_visualization_r.qmd`.
  - Examples for Python: `regression_model.py`, `feature_engineering.py`, `data_visualization_python.qmd`.

## Guidelines

- **Reproducibility & Independence:** Each script should run independently from project root and produce identical results given the same input data. Explicitly set random seeds (`set.seed()` in R, `random.seed()` or `numpy.random.seed()` in Python) where stochastic algorithms are employed.
- **Functional Paradigm:** Encapsulate complex routines into pure functions. Keep data transformations transparent and reproducible.
- **Embed Shortcodes in Quarto:** For Quarto integration, label key output chunks (e.g., `#| label: fig-main-plot`) so that the dynamic manuscript in `Article/` can embed them cleanly via `{{< embed ... >}}` without duplicating analysis code.
- **Style Standards:**
  - **R:** [Tidyverse Style Guide](https://style.tidyverse.org/).
  - **Python:** [PEP 8](https://peps.python.org/pep-0008/).

## Additional Resources

Consult the [TIER Protocol 4.0 AnalysisScripts Guidelines](https://www.projecttier.org/tier-protocol/protocol-4-0/root/scripts/analysis/).
