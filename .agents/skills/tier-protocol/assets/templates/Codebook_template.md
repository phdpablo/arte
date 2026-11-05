# Codebook: [Dataset Name]
> **Protocol:** Project TIER Protocol 4.0  
> **Source File:** `Data/InputData/[raw_dataset.csv]`  
> **Description:** Variable definitions, measurement units, data types, and missing value encodings for the raw dataset.

---

## 1. Dataset Overview

- **Total Observations (Rows):** [e.g. 53,940]
- **Total Variables (Columns):** [e.g. 10]
- **Unit of Observation:** [e.g., Individual respondent / Firm-year / Country-quarter]

---

## 2. Variable Dictionary

| Variable Name | Storage Type | Measurement Unit / Scale | Valid Range / Categories | Missing Value Codes | Description & Operational Definition |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `id` | Integer | ID | 1 to N | None | Unique identifier for each observation |
| `var_numeric` | Float / Double | USD / Percentage / Index | 0.0 to 100.0 | `-99`, `NA` | Continuous metric measuring X |
| `var_category`| String / Factor | Categorical | `Low`, `Medium`, `High` | `Unknown`, `""` | Ordinal classification of attribute Y |
| `date_col` | Date (ISO 8601)| YYYY-MM-DD | 2010-01-01 to 2026-12-31| `NA` | Date on which observation was recorded |

---

## 3. Notes on Missing Data & Imputations
- Document any specific flags, attrition codes, or skip patterns in the original instrument.
