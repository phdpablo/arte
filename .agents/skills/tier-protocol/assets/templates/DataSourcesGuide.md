# Data Sources Guide
> **Protocol:** Project TIER Protocol 4.0  
> **Purpose:** Document provenance, acquisition metadata, and licensing for all raw datasets in `Data/InputData/`.

---

## Dataset 1: [Dataset Name]

- **File Name:** `Data/InputData/[filename.csv]`
- **Source Organization / Producer:** [e.g., Brazilian Institute of Geography and Statistics (IBGE) / World Bank / US Census]
- **Date Collected / Extracted:** YYYY-MM-DD
- **Direct Acquisition URL or DOI:** `https://doi.org/...` or `https://...`
- **Query / API / Extraction Criteria:** [Specify exact filters, years selected, or survey waves extracted]
- **Access Status:** [Open Access / Restricted / Commercial / Synthetic Benchmark]
- **License / Terms of Use:** [e.g., CC-BY 4.0 / Public Domain / Educational Use Only]
- **Corresponding Processing Script:** `Scripts/ProcessingScripts/01_clean_[dataset].R`

### Notes on Raw Format:
[Describe any original idiosyncrasies, such as non-standard missing codes (e.g. 9999), character encoding (UTF-8, Latin-1), or header rows.]
