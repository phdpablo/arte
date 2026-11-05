# Project TIER Protocol 4.0: Comprehensive Specification Reference
> **Source:** Project TIER (Teaching Integrity in Empirical Research)  
> **Official URL:** `https://www.projecttier.org/tier-protocol/protocol-4-0/`  
> **Authors:** Richard Ball & Norm Medeiros

---

## 1. Overview and Core Philosophy

The TIER Protocol specifies the contents and organization of reproduction documentation for a project involving computations with statistical data. 

Documentation meeting TIER specifications contains all data, scripts, and supporting information necessary to enable an interested third party to reproduce all computations underlying results presented in the project report.

### The Four Standards of Reproducibility:
1. **Completeness:** Every numerical result, figure, and table appearing in the report is accounted for.
2. **Soup-to-Nuts:** The chain of computation begins with the original, unmodified data files and continues unbroken to the final outputs.
3. **Portability:** The documentation runs reliably on independent machines without dependence on local author environments.
4. **(Almost) One-Click Reproducibility:** A reviewer can execute the entire pipeline with a single master command.

---

## 2. The Project Folder Hierarchy

All project documentation resides in one root folder (`Project/` or repository root):

```
Project/
├── ReadMe.txt (or ReadMe.md)
├── The Report (Paper.docx / Paper.pdf OR Article/ modular directory)
├── Data/
│   ├── InputData/
│   │   ├── Metadata/
│   │   │   ├── DataSourcesGuide.md
│   │   │   └── Codebooks/
│   │   └── [Input Data Files]
│   ├── IntermediateData/ (Optional)
│   └── AnalysisData/
│       ├── [Analysis Data Files]
│       └── DataAppendix.md
├── Scripts/
│   ├── ProcessingScripts/
│   ├── AnalysisScripts/
│   ├── DataAppendixScripts/
│   └── run_all.R (Master Script for Classic Track)
└── Output/
    ├── Results/
    │   ├── Figures/
    │   └── Tables/
    └── DataAppendixOutput/
```

---

## 3. Data Hierarchy Specifications

### InputData/
- **Input Data Files:** The data files initially obtained or constructed at the beginning of the project.
- **Rule of Immutability:** Never modify input files. They must be bit-for-bit identical to the files downloaded or received from providers.
- **Metadata Folder:** Contains:
  - **Data Sources Guide:** Bibliographic citation, URL/DOI, download date, exact extraction parameters, and licensing.
  - **Codebooks:** Variable definitions, coding schemes, measurement scales, and missing value indicators for every input dataset.

### AnalysisData/
- **Analysis Data Files:** Files containing cleaned, merged, and transformed data ready for statistical modeling. Created strictly by Processing Scripts.
- **Data Appendix File:** Serves as the codebook for the analysis data files, providing definitions, summary statistics, and distributions for each variable used in the models.

### IntermediateData/
- Optional temporary storage for partially processed datasets used at later points during pipeline execution.

---

## 4. Scripts Specifications

### ProcessingScripts/
- Transforms `InputData/` into `AnalysisData/`.
- Executes data cleaning, recoding, dropping observations, filtering, merging, and reshaping.

### AnalysisScripts/
- Reads `AnalysisData/` and estimates statistical models.
- Generates all tables, figures, and numerical artifacts presented in the Report.
- Strictly prohibited from reading directly from `InputData/`.

### DataAppendixScripts/
- Generates descriptive statistics and distribution tables presented in the Data Appendix.

### The Master Script
- A single batch runner script (`run_all.R`, `master.do`) that executes processing, data appendix, and analysis scripts in exact sequential order.
- *Note for Dynamic Documents (Quarto / R Markdown):* The Project TIER specifications state that when using dynamic documents combining narrative and code, compilation (`quarto render`) accomplishes the function of the Master Script.

---

## 5. Output Hierarchy Specifications

### Results/
- Preserves all output files (tables, figures) that correspond 1-to-1 with results appearing in the final Report.
- Every artifact in Results must be 100% regenerable and disposable.

### DataAppendixOutput/
- Stores tables and figures displayed in the Data Appendix.
