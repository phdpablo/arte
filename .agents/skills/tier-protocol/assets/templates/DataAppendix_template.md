# Data Appendix: [Project Title]
> **Protocol:** Project TIER Protocol 4.0  
> **Target Files:** `Data/AnalysisData/[analysis_dataset.csv]`  
> **Purpose:** Detailed descriptive statistics, distributions, and transformations for all model-ready variables.

---

## 1. Analysis Dataset Summary

- **File Name:** `Data/AnalysisData/AnalysisData.csv`
- **Creation Script:** `Scripts/ProcessingScripts/01_clean_data.R`
- **Final Sample Size (N):** [e.g. 10,250 observations]
- **Exclusion / Filtering Criteria:** [Document dropped observations, e.g. age < 18, incomplete surveys]

---

## 2. Descriptive Statistics Table

| Variable | Mean | Std. Dev. | Median | Min | Max | Missing (%) | Definition in Model |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `income_log` | 9.45 | 1.12 | 9.38 | 5.20 | 14.10 | 0.0% | Natural logarithm of annual net income |
| `education_yrs`| 13.80| 2.45 | 14.00 | 8.00 | 22.00 | 0.0% | Years of formal completed schooling |

---

## 3. Data Transformations Log
- List all constructed, interaction, dummy, or normalized variables created from raw inputs.
