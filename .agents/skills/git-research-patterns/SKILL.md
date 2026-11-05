---
name: git-research-patterns
description: Implements version control workflows, Trunk-Based Development (TBD), atomic academic commits, pre-commit data hygiene, and editorial milestone tagging for empirical scientific research and Quarto dynamic compendiums. Use when staging files, writing commit messages, creating branches, checking .gitignore data protection, preventing large datasets (>50MB) or sensitive PII from being tracked, tagging journal submission milestones (submitted, R&R, accepted), or preparing releases for Zenodo archiving.
---

# Git Research Patterns

Disciplined version control engineered specifically for scientific research, dynamic computational compendiums (Quarto / R Markdown / Jupyter), and AI-assisted academic coauthorship.

Treat commits as **save points**, the `main` branch as an **always-renderable compendium**, and commit history as a **transparent record of scientific provenance**.

---

## 1. When to Use This Skill

Activate this skill whenever:
- Staging and committing changes to code (`Scripts/`), narrative (`Article/`), data (`Data/`), or outputs (`Output/`).
- Structuring commit messages using the **Academic Conventional Commits** standard.
- Verifying repository data hygiene before committing (blocking large files $> 50\text{ MB}$, PII, and runtime caches).
- Creating short-lived analytical or writing branches under the **Trunk-Based Development** model.
- Freezing peer-review milestones with **Editorial Release Tags** (`v1.0.0-submitted`, `v1.1.0-rr1`, `v2.0.0-accepted`).
- Preparing the repository for long-term archiving and DOI minting via `zenodo-publish`.

---

## 2. Core Epistemological Principles

### Principle 1: Academic Trunk-Based Development (TBD)
In scientific research, traditional *GitFlow* (`master`, `develop`, `feature/*`, `release/*`) causes severe **semantic and econometric drift**: coauthors or AI agents working on isolated branches for weeks write prose or estimate models against data schemas that have changed on other branches.

**The ARTE 2.0 Trunk-Based Rules:**
1. **The `main` branch is sovereign and always compilable:** Every commit on `main` must pass full compendium rendering with exit code zero (`quarto render = 0`).
2. **Short-Lived Branches (1 to 2 days max):** If exploratory work or speculative model estimation is conducted on a branch, it must be merged back into `main` within 24–48 hours or discarded.
3. **Continuous Integration via Quarto CLI:** Never merge code into `main` without verifying compilation in a clean environment.

```
main ──●──●──●──●──●──●──●──●──●──  (Always compilable: quarto render = 0)
        ╲      ╱  ╲    ╱
         ●──●─╱    ●──╱    ← Short-lived research branches (1-2 days max)
```

---

### Principle 2: The Save Point Pattern (Anti-Hallucination Cage)
AI coding agents write code and text at high speed but are vulnerable to structural regressions (modifying raw data, inserting absolute paths, corrupting YAML headers, or introducing estimation errors).

**The Save Point Protocol:**
- Break every research task into atomic micro-increments:
  $$\text{Implement slice} \longrightarrow \text{Verify render / test} \longrightarrow \text{Commit} \longrightarrow \text{Next slice}$$
- If an agent hallucination occurs during step $N$, do not attempt complex manual patch repairs across a dirty tree. Revert instantly to the uncorrupted save point at step $N-1$:
  ```bash
  git checkout -f HEAD
  ```

---

### Principle 3: Academic Conventional Commits Taxonomy
Standard software engineering commit types (`feat`, `fix`, `chore`) do not capture the scientific workflow. Agents must use the **Academic Commit Taxonomy**, explaining the **methodological intent** (*why*), not just the diff (*what*):

| Type | Scientific Domain | Standard Scope | Example Message |
| :--- | :--- | :--- | :--- |
| `data` | Raw data ingestion, codebooks, data cleaning (TIER 4.0) | `(survey)`, `(clean)`, `(codebook)` | `data(survey): ingest 2026 microdata and update codebook metadata` |
| `model` | Statistical, econometric, or psychometric estimation | `(cfa)`, `(ols)`, `(ml)`, `(iv)` | `model(cfa): switch estimator to WLSMV for ordinal indicators` |
| `text` | Manuscript drafting, editing, or revisions in `Article/` | `(intro)`, `(methods)`, `(results)` | `text(methods): explain identification strategy and control variables` |
| `fig` | Charts, plots, and figures in `Output/` | `(scatter)`, `(residuals)`, `(flow)` | `fig(scatter): add price vs carat dispersion with log scales` |
| `tab` | Summary statistics, correlation and regression tables | `(desc)`, `(reg)`, `(appendix)` | `tab(reg): format 2SLS second-stage estimates with robust errors` |
| `lit` | Bibliography, references, BibTeX entries (`.bib`) | `(bib)`, `(csl)`, `(citations)` | `lit(bib): add BibTeX entry for Project TIER 4.0 specification` |
| `infra` | Runtime, dependencies, Docker, Quarto, Makefile | `(renv)`, `(pyenv)`, `(docker)` | `infra(renv): snapshot lavaan 0.6-19 in renv.lock` |
| `revert` | Undoing a previous commit due to error or failed test | `(model)`, `(text)`, `(data)` | `revert: revert model(cfa) due to negative error variance` |

**Commit Format:**
```text
<type>(<scope>): <methodological intent>

[optional body explaining theoretical justification, data changes, or references]
```

---

### Principle 4: Pre-Commit Data Shield & Git Hygiene
The agent must verify that the staged index does not violate research integrity or repository health before running `git commit`:
1. **File Size Limit ($< 50\text{ MB}$):** Raw datasets $> 50\text{ MB}$ must **never** be committed to Git directly. They break GitHub remote pushes and bloat the repository. Large files must be hosted on an open data repository (Zenodo, OSF, Dataverse) and downloaded via a reproducible script (`download_data.R`).
2. **Confidential & PII Shield:** Ensure no sensitive survey microdata, private keys, or ethics-restricted files are staged.
3. **Runtime & Cache Exclusions:** Never commit ephemeral artifacts:
   - R / Python: `.Rhistory`, `.RData`, `.Renviron`, `.venv/`, `__pycache__/`
   - Quarto / Build: `.quarto/`, `_freeze/`, `docker/cache/`
   - Private sandboxes: `Adm/`, `scratch/`

---

### Principle 5: Editorial Milestones and Release Tagging
Research repositories do not follow continuous commercial software versioning. Version tags correspond to **peer-review and publication milestones**:

```
v1.0.0-submitted  ──>  Initial journal submission (code & data frozen)
       │
v1.1.0-rr1        ──>  Revision 1 (Revise & Resubmit: addressing reviewers)
       │
v1.2.0-rr2        ──>  Revision 2 (if required)
       │
v2.0.0-accepted   ──>  Camera-ready accepted version (triggers Zenodo DOI minting)
```

**Zenodo Webhook Connection:**
When an accepted release tag (e.g., `v2.0.0-accepted`) is pushed (`git push --tags`), the native GitHub-Zenodo webhook automatically takes a permanent snapshot, ingests `CITATION.cff` and `.zenodo.json`, and mints a persistent citable DOI.

---

## 3. Agent Operating Modes

### Mode 1: Daily Research Commit & Save Point
Use when saving a verified increment of work:
1. **Inspect status:** Run `git status -s` to see modified files.
2. **Stage selectively:** Stage only the specific files for this atomic change (e.g., `git add Article/03_methods.qmd`). Never use blind `git add .` if unrelated files or untracked data exist.
3. **Audit data shield:** Run the bundled hygiene auditor:
   ```bash
   python .agents/skills/git-research-patterns/scripts/audit_git_research.py --check-staged
   ```
4. **Validate intent and commit:**
   ```bash
   git commit -m "text(methods): describe identification strategy and control variables"
   ```

---

### Mode 2: Pre-Commit Data Shield & Git Hygiene Audit
Use before committing or when initializing a research repository:
1. Run repository-wide audit:
   ```bash
   python .agents/skills/git-research-patterns/scripts/audit_git_research.py --audit-repo
   ```
2. Verify that `.gitignore` contains all mandatory scientific exclusions. If missing, copy from the bundled template:
   ```bash
   # Template location:
   .agents/skills/git-research-patterns/assets/templates/gitignore_research_template
   ```

---

### Mode 3: Short-Lived Analytical Branching
Use when testing alternative econometric models or exploratory hypotheses:
1. **Create short-lived branch:**
   ```bash
   git checkout -b model/explore-wls-estimator
   ```
2. **Execute and verify:** Run scripts, test alternative estimators, verify model diagnostics.
3. **If successful:**
   ```bash
   quarto render   # Verify exit code 0
   git commit -m "model(cfa): confirm WLSMV convergence with robust errors"
   git checkout main
   git merge --ff-only model/explore-wls-estimator
   git branch -d model/explore-wls-estimator
   ```
4. **If unsuccessful / failed test:** Discard branch immediately without polluting `main`:
   ```bash
   git checkout main
   git branch -D model/explore-wls-estimator
   ```

---

### Mode 4: Editorial Milestone Tagging & Release Handoff
Use when freezing the repository for journal submission, R&R, or publication:
1. **Ensure working tree is clean:** `git status` must report clean.
2. **Verify complete build:** Execute `quarto render` or `make render` with exit code `0`.
3. **Check Zenodo readiness:**
   - Suggest running the `zenodo-publish` skill in `audit` mode to ensure `CITATION.cff`, `.zenodo.json`, and licenses are valid.
4. **Create annotated tag:**
   ```bash
   git tag -a v1.0.0-submitted -m "Initial submission to Journal of Reproducible Research"
   # Or for revision:
   git tag -a v1.1.0-rr1 -m "Revise and Resubmit round 1"
   # Or for final acceptance:
   git tag -a v2.0.0-accepted -m "Accepted camera-ready version - release to Zenodo"
   ```
5. **Push tag to remote:**
   ```bash
   git push origin <tag-name>
   ```

---

## 4. Matrix of Anti-Patterns & Remediations

| Anti-Pattern | Severity | Why it Fails | Required Remediation |
| :--- | :---: | :--- | :--- |
| **Monolithic Commit (`git commit -am "update"`)** | High | Destroys granularity; impossible to isolate an AI regression. | Split changes into atomic units (`data`, `model`, `text`). Commit each slice separately. |
| **Committing Raw Data $> 50\text{ MB}$** | Critical | Breaks GitHub push; bloats repo cloning forever. | Unstage file. Add to `.gitignore`. Host on Zenodo/OSF and provide download script. |
| **Committing Runtime Artifacts (`.Rhistory`, `.venv/`)** | High | Leaks local paths, environment pollution, security hazard. | Add to `.gitignore`. Remove from cache: `git rm -r --cached <file>`. |
| **Committing with Broken Render (`quarto render != 0`)** | Critical | Violates TBD; poisons the `main` branch for coauthors. | Never commit broken code to `main`. Revert or fix before committing. |
| **Long-Lived Feature Branches ($> 3\text{ days}$)** | Medium | Accumulates merge debt and semantic econometric drift. | Break task into smaller daily increments; merge back to `main` within 24–48 hours. |
| **Vague Commit Message ("fix bug")** | Medium | Fails provenance audit; doesn't explain methodological intent. | Use `<type>(<scope>): <intent>` explaining the scientific *why*. |

---

## 5. Tooling & Script Reference

The skill includes a deterministic Python auditor located at:
[`scripts/audit_git_research.py`](file:///c:/Github/arte/.agents/skills/git-research-patterns/scripts/audit_git_research.py)

**CLI Options:**
- `--check-staged`: Audits staged files for forbidden files, secrets, and size $> 50\text{ MB}$.
- `--check-msg "<message>"`: Validates commit message against the Academic Conventional Commits taxonomy.
- `--audit-repo`: Verifies repository root, `.gitignore` presence, untracked large files, and editorial tag format.

---

## 6. Guardrail Matrix Mapping

This skill strictly enforces the following guardrails from [`Adm/GUARDRAILS_MATRIX.md`](file:///c:/Github/arte/Adm/GUARDRAILS_MATRIX.md):
- **[PROJ-01]** Relative Paths Only (checked via pre-commit hygiene).
- **[DATA-01]** Sacred Immutability of Raw Data (tracked via atomic `data` commits).
- **[ENV-01]** Package Snapshot Freezing (tracked via `infra(renv)` and `infra(pyenv)`).
- **[COMP-01]** Sovereign Build Command (TBD mandates `quarto render = 0` on `main`).
- **[COMP-02]** Regenerable Outputs (never track unverified binary results).
