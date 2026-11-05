# Academic Git Reference: Principles of Version Control in Scientific Research

## 1. Trunk-Based Development (TBD) vs. GitFlow in Empirical Research

### The Failure of GitFlow in Science
GitFlow was introduced by Vincent Driessen (2010) for scheduled, multi-version packaged software engineering (e.g., operating systems, desktop applications). It introduces complex branch hierarchies:
- `master`
- `develop`
- `feature/*`
- `release/*`
- `hotfix/*`

In empirical research and dynamic computational compendiums, GitFlow produces severe pathologies:
1. **Divergence between data, analysis and manuscript:** When a researcher works on an isolated branch for weeks (e.g., `feature/discussion`), while another coauthor or AI agent modifies data cleaning routines on `develop`, merging causes silent inconsistencies. The discussion interprets statistical estimates that no longer exist in the revised dataset.
2. **Context Window Fragmentation:** AI coding agents struggle with multi-branch synchronization, frequently losing track of which dataset version corresponds to which script.
3. **Merge Debt & Text Conflicts:** Merging long-lived branches in Prose (`.qmd`), BibTeX (`.bib`), and analysis scripts generates complex conflict markers that risk corrupting text and data tables.

### The Research Trunk-Based Model
Trunk-Based Development (TBD) posits that:
- **`main` is Sovereign and Always Renderable:** Validate computational changes with relevant execution checks. Use proportionate local checks for prose and documentation changes.
- **Short-Lived Branches (1 to 2 days):** Branches are created strictly for isolated tasks (e.g., exploring an alternative estimator or drafting a distinct section) and merged back into `main` immediately upon verification.
- **Micro-Increments:** Work is broken into small, atomic, independently verifiable slices.

```
main ──●──●──●──●──●──●──●──●──●──  (Relevant pipeline verified before integration)
        ╲      ╱  ╲    ╱
         ●──●─╱    ●──╱    ← Short-lived research branches (1-2 days max)
```

---

## 2. The Save Point Pattern: Countering AI Hallucinations

AI coding agents write code and text at high speed. However, they are prone to structural hallucinations:
- Inventing local absolute paths (`C:/Users/...`)
- Modifying raw input data to force model convergence
- Breaking YAML frontmatter formatting
- Introducing analytical errors

The **Save Point Pattern** records a verified task increment. A saved repair is distinct from a fully verified integration or release; document unrelated existing failures and use the shared policy:
$$\text{Implement slice} \longrightarrow \text{Verify affected behavior} \longrightarrow \text{Commit} \longrightarrow \text{Next slice}$$

If a change fails, inspect the task diff and preserve prior/coauthor changes, staged content and untracked files. Undo only the agent's edits. A forced checkout/reset is not an automatic recovery procedure; overlapping work requires establishing ownership before discarding anything. Commit only when the user requested it.

---

## 3. Academic Semantic Commits

Conventional Commits (`feat`, `fix`, `chore`) were developed for software applications. This research-oriented taxonomy describes the intent of changes. Named methods, packages and datasets in the example column are illustrative and do not define the project's methodology:

| Type | Domain | Examples |
| :--- | :--- | :--- |
| `data` | Raw data ingestion, data dictionary, cleaning, TIER 4.0 ops | `data(survey): ingest 2026 raw wave and update codebook` |
| `model` | Analytical procedures, specifications and model changes, where applicable | `model(cfa): switch estimator to WLSMV for ordinal variables` |
| `text` | Manuscript drafting, editing, or revisions in `Article/` | `text(methods): describe identification strategy and controls` |
| `fig` | Visual artifacts, charts, diagnostic plots in `Output/` | `fig(scatter): add diamond price dispersion plot` |
| `tab` | Tables reporting project data or analytical outputs | `tab(descriptive): add kurtosis and skewness to baseline table` |
| `lit` | Citations, literature reviews, BibTeX entries (`.bib`) | `lit(reproducibility): add citations for Project TIER and Peng (2011)` |
| `infra` | Dependencies (`renv`, `requirements.txt`), Docker, Quarto, Makefile | `infra(renv): snapshot lavaan 0.6-19 and update renv.lock` |
| `revert` | Reverting a previous commit due to error or failed test | `revert: revert model(cfa) due to negative variance estimate` |

---

## 4. Editorial Milestones and Release Tagging

Unlike commercial software versions (`v1.0.0`, `v1.0.1`), academic version control tracks the peer-review and publication lifecycle:

1. `v1.0.0-submitted`: Initial submission to journal. Freezes code, data, and manuscript.
2. `v1.1.0-rr1`: Revision 1 (Revise & Resubmit). Addresses reviewer comments.
3. `v1.2.0-rr2`: Revision 2 (if required).
4. `v2.0.0-accepted`: Camera-ready version accepted for publication.

### The Zenodo Webhook Connection
With integration enabled, publishing a GitHub Release (not merely pushing a tag) starts archival processing:
1. Archives the complete snapshot in CERN data servers.
2. Ingests metadata from `CITATION.cff` and `.zenodo.json`.
3. Issues a persistent, citable Digital Object Identifier (DOI).
