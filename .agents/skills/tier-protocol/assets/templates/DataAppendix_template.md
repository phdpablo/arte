# Data Appendix: [Project Title]
> **Protocol:** Project TIER Protocol 4.0  
> **Target Files:** `Data/AnalysisData/[analysis_dataset.csv]`  
> **Purpose:** Document the analysis inputs and their preparation. Adapt the sections to the project's data and methods; no particular analysis or variable type is required.

---

## 1. Analysis Dataset Summary

- **File Name:** `Data/AnalysisData/AnalysisData.csv`
- **Creation Script:** `Scripts/ProcessingScripts/01_clean_data.R`
- **Final Sample Size (N):** [e.g. 10,250 observations]
- **Exclusion / Filtering Criteria:** [Document dropped observations, e.g. age < 18, incomplete surveys]

---

## 2. Data Characteristics (Adapt to the Project)

The numeric table below is an optional illustration, not a required analysis. Replace its variables and summaries with suitable documentation for the actual data; omit numerical summaries when they do not apply.

| Variable | Mean | Std. Dev. | Median | Min | Max | Missing (%) | Definition in Model |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `income_log` | 9.45 | 1.12 | 9.38 | 5.20 | 14.10 | 0.0% | Natural logarithm of annual net income |
| `education_yrs`| 13.80| 2.45 | 14.00 | 8.00 | 22.00 | 0.0% | Years of formal completed schooling |

---

## 3. Data Transformations Log
- Record the transformations actually applied, their purpose and the scripts that reproduce them. If no transformation was needed, state that explicitly.
