---
name: arte-protocol
description: >-
  Coordinate work on ARTE research compendiums: project organization, R/Python workflows, Quarto publishing, environments and requested publication audits. Route to the relevant specialized skill while preserving user scope. Use for ARTE workflow or infrastructure tasks; a request for explanation or review does not authorize edits, execution or publication.
---

**ARTE integration:** When used in the ARTE suite, apply the [shared policy](references/shared-policy.md) for authority, domain ownership, path contexts, verification stages and reporting. Consult only the relevant specialists; generic examples do not override project decisions.

# ARTE Protocol: Sovereign Compendium Orchestrator

The master orchestration protocol for **ARTE 2.0 (Article Reproducibility Template and Environment)**. 

ARTE 2.0 transforms an academic repository into an **executable, self-exemplifying meta-article** that compiles simultaneously to a publication-ready PDF and an interactive pedagogical web compendium.

This skill coordinates the relevant parts of the research workflow. Apply only the mode and actions needed for the current request. Read-only explanations and reviews remain read-only. Changes to packages, code, Git history, releases or publication require scope provided by the user. Use the current user request and versioned project sources for context; no private administrative file is required.

---

## 1. The Core Epistemological Axioms

### Principle 1: Proportionate Computational Verification
- Use local inspection for a narrowly scoped prose/documentation change. Test changed helpers with representative fixtures. Render the manuscript when the requested work changes its computational or publication behavior.
- Report the exact checks performed and any checks not performed. A failed relevant check remains unresolved; do not silently enlarge the task to unrelated repairs.
- `quarto render` returning zero verifies the observed compilation under the tested conditions. It does not establish statistical validity, exact environment equivalence or publication readiness. Cache/freeze/pre-render settings affect what was executed.
- Instructions and static scanners guide behavior; they are not technical access controls or a guarantee against hallucination.

---

### Axiom 2: The Deterministic Cage (Anti-Hallucination Containment)
LLMs generate fluent prose and code but lack intrinsic awareness of computational provenance. The agent operates inside a bounded cage:
- **Raw Data Immutability:** Preserve original datasets in `Data/InputData/`; update documentation under its `Metadata/` subdirectory only within the requested scope.
- **Path Context (FILE-01):** Resolve analytical data/outputs portably from the configured project root; document resources relative to their including source; skill resources relative to their skill file. Discovered paths, temporary paths and fixed container executables such as `/opt/venv/bin/python` are valid infrastructure. Do not replace them merely to enforce relative-path style.
- **Process Isolation:** Keep data processing, empirical analysis, and manuscript narrative decoupled.

---

### Axiom 3: The Dual Audience Pattern
All empirical demonstrations in manuscript chapters (`Article/*.qmd`) must satisfy two distinct audiences simultaneously:
1. **The Journal Reviewer (PDF Output):** Demands clean, elegant, standard academic prose without inline code clutter.
2. **The Open Science Community (HTML Output):** Demands full pedagogical transparency with runnable code and procedural walkthroughs.

**Implementation pattern:** The analytical code below is illustrative; it demonstrates conditional presentation and does not prescribe a method or package.

````markdown
:::: {.content-visible unless-format="pdf"}
::: {.callout-note collapse="true"}
## Methodological Procedure & Code Demonstration (Web Only)

Explain the empirical purpose, algorithms, and interpretation.

```{r}
#| eval: false
# Example code shown for inspection
fit <- cfa(model_syntax, data = analysis_df)
summary(fit, fit.measures = TRUE)
```

:::
::::
````

---

## 2. State Sensing: The 4 Operational Modes

Select the workflow from the user's request. Use `scripts/doctor_arte.py` when a structural/configuration diagnostic is useful. It inspects directories and YAML syntax (PyYAML required) and suggests modes 1–3; mode 4 is an explicitly requested audit, never a readiness certificate inferred from file presence. Exit 0 means implemented checks passed, 1 indicates errors, 2 indicates incomplete validation.

```
[Empty/Broken Repo]   ──> MODE 1: SCAFFOLD (Folder & config initialization)
                               │
[Template Cloned]     ──> MODE 2: ONBOARDING (Metadata & environment setup)
                               │
[Research in Progress]──> MODE 3: ACTIVE RESEARCH (Empirical cycle & writing)
                               │
[Submission Ready]    ──> MODE 4: AUDIT & PUBLICATION (Freeze, score, tag & DOI)
```

---

### Mode 1: Scaffold (New Project Initialization)
Use when starting in an empty or partially scaffolded repository:
1. **Scaffold Directory Architecture:**
   - `Article/` (modular manuscript chapters, `references.bib`, and `Citation/` directory with pre-installed CSL styles)
   - `Data/InputData/` and `Data/AnalysisData/` (TIER 4.0 data governance)
   - `Scripts/ProcessingScripts/` and `Scripts/AnalysisScripts/`
   - `Output/Results/`
   - Optional private administrative workspace; never required by the distributed skills or diagnostic.
2. **Deploy Configuration Files:**
   - Create missing `_quarto.yml`, `Makefile` and `.gitignore` entries as requested; preserve existing configuration and selected workflow. Use the TIER specialist for the relevant scaffold rather than creating a competing entry point.
3. **Verify Initialization:** Run `python .agents/skills/arte-protocol/scripts/doctor_arte.py`.

---

### Mode 2: Onboarding (Template Customization)
Use when a researcher clones an existing ARTE 2.0 template (e.g. `starter`):
1. **Diagnose Compendium Health:** Run `doctor_arte.py` and `quarto check`.
2. **Personalize Project Metadata:** Edit `_quarto.yml`:
   - Replace title, subtitle, author names, affiliations, and ORCIDs.
   - Configure CSL citation style (select from pre-installed styles in `Article/Citation/` or add a new style from Zotero) and bibliography path (`Article/references.bib`).
3. **Restore Language Environments:**
   - If using R: Trigger `renv-patterns` to run `renv::restore()`.
   - If using Python: Use `python-env-patterns` to restore the selected project/container environment; create a host `.venv` only if needed within requested setup.
4. **Compile Baseline:** When setup/execution is requested, run `quarto render` and report the observed result. Explain-only requests do not run this workflow.

---

### Mode 3: Active Empirical Research & Writing (Daily Workflow)
Use during data preparation, analysis and manuscript composition:
1. **Enforce Two-Track Data Ingestion:**
   - Trigger `tier-protocol` when adding new raw datasets. Verify codebook and `DataSourcesGuide.md`.
2. **Polyglot Execution:**
   - For relevant R style/function work, consult `r-style-guide`. Add `tidyverse-patterns` only when the task uses tidyverse APIs or the user requests that approach; R base and path-only tasks do not automatically require it.
   - When writing Python: Trigger `python-patterns` (PEP 8, type hints, pathlib).
3. **Manuscript Composition:**
   - Trigger `quarto-authoring` for cross-references, equations, and sub-figures.
   - Enforce the **Dual Audience Pattern** on all pedagogical chunks.
4. **Save, Integrate and Release:**
   - When a commit is requested, use `git-research-patterns` for indexed-blob hygiene and academic commit messages. A verified repair may be saved with an unrelated existing build failure documented. Main-branch integration follows project acceptance rules; a reproducible release requires its essential checks to pass. Otherwise report verified changes without staging or committing.

---

### Mode 4: Publication Audit & Closing Release
Use when a publication audit or release is requested. Audit-only work reports findings without modifying files, freezing dependencies, creating tags or publishing. Carry out the following actions only where they are part of the requested work:
1. **Adversarial Code Review:**
   - Trigger `critical-code-reviewer` to audit scripts and notebooks for numerical edge cases, leaked absolute paths, or unhandled exceptions.
2. **Cold Headless Build:**
   - For a requested clean reproduction, inspect cache/freeze and notebook hooks. These entry points run the configured workflow; they are not automatically cold builds:
     - Linux / macOS: `make docker-audit` or `make render`
     - Windows: `docker/arte.bat` (option 1: Audit) or `make render`
   - Verify the actual output paths from `_quarto.yml` and the observed exit code. Do not infer scientific validity from the build.
3. **Snapshot Dependencies:**
   - Freeze R state via `renv-patterns` (`renv::snapshot()`).
   - Record Python state via `python-env-patterns`, keeping direct/runtime requirements separate from an exact resolved environment where used.
4. **Zenodo Readiness & DOI Minting:**
   - Use `zenodo-publish` to assess the intended release snapshot. Confirmed blockers and essential unknowns override numerical scores; no score alone establishes readiness.
   - Trigger `zenodo-publish` in `metadata` mode to generate/verify `CITATION.cff` and `.zenodo.json`.
5. **Editorial Tagging:**
   - Trigger `git-research-patterns` to create the annotated milestone release tag:
     ```bash
     git tag -a v1.0.0-submitted -m "Initial submission to journal"
     # Or for final camera-ready version:
     git tag -a v2.0.0-accepted -m "Accepted camera-ready release - Zenodo DOI trigger"
     git push origin v1.0.0-submitted  # Only for an explicitly requested remote release
     ```
6. **Publication:** Tie the verified code, data references, locks and metadata to the same release commit. Inspect metadata at the tag, not the current default branch. A pushed tag alone does not publish a GitHub Release; when requested, publish the Release and verify the resulting record/DOI. Deploy to GitHub Pages only when requested.

---

## 3. Declarative Routing Table to Satellite Skills

Select the smallest set of relevant specialists. The [shared policy](references/shared-policy.md#authority-and-ownership) assigns domain ownership and conflict resolution. Routing means consulting the applicable guidance, not automatically running every workflow or activating all skills:

| User Request / Task | Delegate To Skill | Key Mandate |
| :--- | :--- | :--- |
| Ingest raw data, create codebook, organize TIER folders | [**`tier-protocol`**](../tier-protocol/SKILL.md) | Enforce immutability of `Data/InputData/`. |
| Stage changes, check file size, academic commit, tags | [**`git-research-patterns`**](../git-research-patterns/SKILL.md) | Block files >50MB; enforce TBD on `main`. |
| Manage R packages, renv.lock, restore, snapshot | [**`renv-patterns`**](../renv-patterns/SKILL.md) | Never put `install.packages()` in `.qmd`. |
| Manage Python virtualenv, requirements.txt, kernel | [**`python-env-patterns`**](../python-env-patterns/SKILL.md) | Use the selected environment; distinguish direct requirements from resolved versions. |
| Quarto cross-refs, math, YAML, callout syntax | [**`quarto-authoring`**](../quarto-authoring/SKILL.md) | Follow official Posit Quarto guidelines. |
| Write or refactor tidyverse-specific R operations | [**`tidyverse-patterns`**](../tidyverse-patterns/SKILL.md) | Preserve locked versions and existing conventions; apply relevant APIs without imposing new dependencies. |
| Design clean R functions and scripts | [**`r-style-guide`**](../r-style-guide/SKILL.md) | Enforce type stability and pure functions. |
| Write or review Python analytical code | [**`python-patterns`**](../python-patterns/SKILL.md) | Enforce PEP 8, pathlib, and typing hints. |
| Conduct pre-submission code review and QA | [**`critical-code-reviewer`**](../critical-code-reviewer/SKILL.md) | Ruthlessly identify flaws and leaks. |
| Audit Zenodo readiness, generate CFF, mint DOI | [**`zenodo-publish`**](../zenodo-publish/SKILL.md) | Verify the intended snapshot, metadata and archival outcome. |

---

## Combined assessment

Apply the [shared result contract](references/shared-policy.md#results-passed-back-to-the-orchestrator). For each check capture scope, observed command/evidence and raw result, confirmed findings, coverage gaps, contextual dispositions and the requested next action affected. Normalize to PASS, FINDINGS, INCOMPLETE or NOT_RUN after interpreting the tool-specific result; exit zero and numerical scores alone do not establish suite-wide success.

Reconcile overlapping findings once, keep disagreements explicit, and let confirmed blockers for the requested next action take precedence over other successful checks. A completed review can report findings while publication remains unready. Before recording a render result, inspect the [shared cache/freeze policy](references/shared-policy.md#cache-and-freeze-policy); preserve local defaults unless the user selects distribution of frozen results.

---

## 4. Headless Docker Protocol & Infrastructure Guardrails

ARTE 2.0 provides containerized development and reproduction. Containers reduce environment differences; outcomes still require verification under the tested image, data and execution settings.

### The 1-Command Interfaces:
- **Unix / macOS / Linux:** `make render` (compiles full compendium), `make docker-audit` (runs the configured audit service in a container).
- **Windows:** `docker/arte.bat` (interactive menu with options for Audit, RStudio, Jupyter, and Dev) or `make render`.

### Infrastructure Shield Rules:
1. **Never alter port mappings** arbitrarily.
2. **Never modify `docker/Dockerfile`** without explicit user consent.
3. **STRICT PROHIBITION against destructive commands:** Never execute `docker system prune -a` or commands that wipe the persistent package cache in `docker/cache/`.

---

## 5. Matrix of Anti-Patterns & Remediations

| Anti-Pattern | Severity | Why it Fails | Required Remediation |
| :--- | :---: | :--- | :--- |
| **Claiming checks that were not run** | High | Misstates the evidence. | Choose checks proportionate to the task and report their actual scope and outcome. |
| **Monolithic Single-File Manuscript** | High | Clutters context window; impedes modular review. | Keep chapters decoupled in `Article/*.qmd`. |
| **Machine-specific analytical paths** | High | Breaks portable data lookup. | Apply FILE-01 according to analytical, document and infrastructure context. |
| **Modifying Files in `Data/InputData/`** | Critical | Destroys raw data provenance. | Read-only input data; write to `Data/AnalysisData/`. |
| **Putting Visible Code in Submission PDF** | Medium | Violates journal guidelines. | Wrap pedagogical chunks in `unless-format="pdf"`. |
| **Bypassing Satellite Skills** | Medium | Re-invents inconsistent git, env, or data practices. | Delegate to specialized satellite skills. |

---

## 6. Diagnostic Tooling Reference

The skill includes the automated health inspector located at:
[`scripts/doctor_arte.py`](scripts/doctor_arte.py)

Run anytime to inspect compendium health:
```bash
python .agents/skills/arte-protocol/scripts/doctor_arte.py
```

For changes to the bundled helpers, run the cross-skill regression suite in temporary fixtures:
```bash
python -B -m unittest discover -s .agents/skills/arte-protocol/tests -v
```
The suite exercises helpers without rendering the article or changing the project Git state.
