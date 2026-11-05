---
name: git-research-patterns
description: Implements version control workflows, Trunk-Based Development (TBD), atomic academic commits, pre-commit data hygiene, and editorial milestone tagging for empirical scientific research and Quarto dynamic compendiums. Use when staging files, writing commit messages, creating branches, checking .gitignore data protection, preventing large datasets (over 50 MiB) or sensitive PII from being tracked, tagging journal submission milestones (submitted, R&R, accepted), or preparing releases for Zenodo archiving.
---

**ARTE integration:** When used in the ARTE suite, apply the [shared policy](../arte-protocol/references/shared-policy.md) for authority, domain ownership, path contexts, verification stages and reporting. Consult only the relevant specialists; generic examples do not override project decisions.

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
In scientific research, traditional *GitFlow* (`master`, `develop`, `feature/*`, `release/*`) can produce **divergence between data, analysis and manuscript**: coauthors or agents may work against project inputs or procedures that have changed on other branches.

**The ARTE 2.0 Trunk-Based Rules:**
1. **The `main` branch is sovereign and always compilable:** Computational changes should be verified by the relevant execution checks before integration. A small prose or documentation change can be checked locally; report when a full render was not run.
2. **Short-Lived Branches (1 to 2 days max):** If exploratory analysis or writing is conducted on a branch, prefer integrating it frequently when scientifically and technically ready; preserve work if it takes longer.
3. **Integration Checks:** For computational changes, verify the relevant pipeline and repository acceptance requirements before integration. A requested commit recording a verified repair can document an unrelated existing build failure without claiming integration/release readiness. Do not expand a prose-only task into a build or merge.

```
main ──●──●──●──●──●──●──●──●──●──  (Relevant pipeline verified before integration)
        ╲      ╱  ╲    ╱
         ●──●─╱    ●──╱    ← Short-lived research branches (1-2 days max)
```

---

### Principle 2: The Save Point Pattern (Anti-Hallucination Cage)
AI coding agents write code and text at high speed but are vulnerable to structural regressions (modifying raw data, inserting absolute paths, corrupting YAML headers, or introducing analytical errors).

**The Save Point Protocol:**
- Break every research task into atomic micro-increments:
  $$\text{Implement slice} \longrightarrow \text{Verify render / test} \longrightarrow \text{Commit} \longrightarrow \text{Next slice}$$
- If a change fails, inspect the diff against the task's starting state and undo only the agent's own changes. Preserve pre-existing and coauthor changes, staged content, and untracked files. Do not use forced checkout/reset or delete a branch as automatic recovery. If changes overlap and ownership cannot be established, explain the conflict before discarding anything.
- A request to inspect, review, or edit does not authorize commits, merges, tags, pushes, or publication. Perform those operations only when included in the user's request; otherwise report the prepared changes.

---

### Principle 3: Academic Conventional Commits Taxonomy
Standard software engineering commit types (`feat`, `fix`, `chore`) do not capture the scientific workflow. Agents must use the **Academic Commit Taxonomy**, explaining the **methodological intent** (*why*), not just the diff (*what*):

The scopes, methods and packages named below are illustrative. Choose the type and scope that describe the actual work; these examples do not select an analysis or add dependencies.

| Type | Scientific Domain | Standard Scope | Example Message |
| :--- | :--- | :--- | :--- |
| `data` | Raw data ingestion, codebooks, data cleaning (TIER 4.0) | `(survey)`, `(clean)`, `(codebook)` | `data(survey): ingest 2026 microdata and update codebook metadata` |
| `model` | Analytical procedures, specifications and model changes, where applicable | `(cfa)`, `(ols)`, `(ml)`, `(iv)` | `model(cfa): switch estimator to WLSMV for ordinal indicators` |
| `text` | Manuscript drafting, editing, or revisions in `Article/` | `(intro)`, `(methods)`, `(results)` | `text(methods): explain identification strategy and control variables` |
| `fig` | Charts, plots, and figures in `Output/` | `(scatter)`, `(residuals)`, `(flow)` | `fig(scatter): add price vs carat dispersion with log scales` |
| `tab` | Tables reporting the project's data or analytical outputs | `(desc)`, `(reg)`, `(appendix)` | `tab(reg): format 2SLS second-stage estimates with robust errors` |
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
2. **Confidential & PII Shield:** Ensure no confidential research data, private keys or restricted files are staged.
3. **Runtime & Cache Policy:** Exclude ephemeral runtime files and apply the documented exceptions for distributed frozen results:
   - R / Python: `.Rhistory`, `.RData`, `.Renviron`, `.venv/`, `__pycache__/`
   - Quarto / Build: `.quarto/`, `docker/cache/`; `_freeze/` is ignored by default in ARTE. If frozen-output distribution is explicitly chosen, follow the shared policy to review and intentionally version the needed artifacts.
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
With GitHub-Zenodo integration enabled, publishing a GitHub Release triggers archival processing. Pushing a tag alone does not publish a Release. Verify the resulting record and DOI before reporting successful deposition. See [Zenodo release documentation](https://help.zenodo.org/docs/github/archive-software/github-upload/).

---

## 3. Agent Operating Modes

### Mode 1: Daily Research Commit & Save Point
Use when the user requests saving a verified increment. This is not permission to integrate or publish; document any unrelated existing build failure:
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
Use when testing alternative analytical procedures or other exploratory changes:
1. **Create short-lived branch:**
   ```bash
   git checkout -b analysis/explore-alternative
   ```
2. **Execute and verify:** Run the affected procedures and checks appropriate to the analysis.
3. **If successful:**
   ```bash
   quarto render   # Verify exit code 0
   git commit -m "model(analysis): verify alternative procedure outputs"
   git checkout main
   git merge --ff-only analysis/explore-alternative
   git branch -d analysis/explore-alternative
   ```
4. **If unsuccessful:** Report the failed check and preserve the branch and working changes. Switch or delete a branch only when requested and after confirming that its work is preserved.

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
| **Claiming integration/release readiness with failed required checks** | High | Conflates a saved repair with a verified main branch or release. | Apply the shared stage-specific acceptance criteria. A requested save may document a verified repair and an unrelated existing failure; it does not certify the full build. |
| **Long-Lived Feature Branches** | Review | Can accumulate integration conflicts. | Prefer smaller increments; preserve ongoing work rather than enforcing a deadline or deletion. |
| **Vague Commit Message ("fix bug")** | Medium | Fails provenance audit; doesn't explain methodological intent. | Use `<type>(<scope>): <intent>` explaining the scientific *why*. |

---

## 5. Tooling & Script Reference

The skill includes a deterministic Python auditor located at:
[`scripts/audit_git_research.py`](scripts/audit_git_research.py)

**CLI Options:**
- `--check-staged`: Inspects indexed blobs for forbidden paths, size over 50 MiB, and heuristic secret/PII indicators. Exit 0: checked items passed; 1: finding requiring correction/review; 2: incomplete coverage or tooling error. No result guarantees absence of sensitive data.
- `--check-msg "<message>"`: Validates commit message against the Academic Conventional Commits taxonomy.
- `--audit-repo`: Verifies repository root, representative `.gitignore` exclusions and the latest tag convention. It does not replace indexed-content inspection.

---

## 6. Shared policy responsibilities

The [shared policy](../arte-protocol/references/shared-policy.md) defines the identifiers and stages used here:
- **FILE-01:** Honor portable analytical paths and the distinct contexts for document and infrastructure paths; indexed-content hygiene is not an absolute-path linter.
- **DATA-01:** Preserve original data and collaborators' changes; commit history records provenance but does not prove immutability.
- **ENV-01:** Include verified dependency records in the requested save/release snapshot.
- **COMP-01:** Distinguish a requested save, main-branch integration and public release; report the relevant checks and unrelated existing failures.
- **COMP-02:** Review generated artifacts in their documented context; byte identity is not presumed.

Return the check scope, raw results, confirmed findings and coverage gaps for the orchestrator's combined assessment.
