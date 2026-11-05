# ARTE shared policy

This versioned reference defines the shared rules for skills working together under ARTE. It is distributed with the skills; private administrative documents are not normative dependencies. Read the sections relevant to the task rather than loading every specialist.

## Authority and ownership

1. Follow the user's current request, applicable repository instructions and established scientific decisions. A request for inspection does not authorize changes; an editing request does not inherently authorize commits or publication.
2. Use this policy for the suite's shared invariants, paths, verification stages and coordination. The orchestrator selects the relevant work; a workflow diagram is not authorization for every action it contains.
3. The domain specialist owns implementation details within those boundaries. General programming preferences do not override domain rules, established project versions, file organization or the researcher's methodological choices.
4. For a real unresolved conflict, state the competing instructions and practical consequence. Use existing evidence to resolve routine choices; seek a decision only when the alternatives materially affect the requested outcome. Do not silently change architecture, dependencies or methods to satisfy a style preference.

| Domain | Responsible skill | Boundary |
| --- | --- | --- |
| Scope, workflow selection, combined assessment | `arte-protocol` | Coordinates the request; does not certify scientific validity. |
| Data provenance, derived datasets, codebooks | `tier-protocol` | Preserves originals and documents transformations. |
| R package installation, restoration, lock state | `renv-patterns` | Chooses the existing R environment and validates dependency changes. |
| Python environment, direct/runtime requirements, resolved versions, kernels | `python-env-patterns` | Preserves the selected host/container environment. |
| Quarto syntax, engines, source-relative resources, output formats | `quarto-authoring` | Implements the established publication design. |
| General R function/style guidance | `r-style-guide` | Applies to relevant R work without imposing tidyverse or new dependencies. |
| Tidyverse-specific R operations | `tidyverse-patterns` | Applies only to relevant APIs and installed/locked versions. |
| Python code idioms | `python-patterns` | Does not impose application scaffolding on research scripts. |
| Index hygiene, requested commits, branches and tags | `git-research-patterns` | Preserves other work and distinguishes save/integrate/release. |
| Review of affected code and user-facing artifacts | `critical-code-reviewer` | Reports evidence and respects pedagogical conventions. |
| Deposition metadata and requested archival integration | `zenodo-publish` | Verifies the exact release snapshot and resulting record. |

## Method neutrality and illustrative examples

ARTE governs organization, execution, provenance and publication; it does not select a research field, study design, analytical method, estimator or analytical package. Follow the researcher's decisions and the actual project's requirements. Do not infer methodological choices or install dependencies from a demonstration in a skill.

Named methods, datasets and libraries in explicitly illustrative code, example commit messages or optional templates show syntax or workflow only. Adapt them to the task rather than treating them as defaults. Infrastructure tools remain specific to the relevant capability (for example renv for R environments); library-specific guidance applies only when that library is actually relevant. Examples are not evidence that a procedure is suitable for the user's research.

## Shared rules and stable identifiers

These identifiers describe rules, not claims that every helper fully enforces them. A specialist may cite an identifier only with its meaning below.

| ID | Rule |
| --- | --- |
| DATA-01 | Preserve original datasets in `Data/InputData/`. Creating/updating requested documentation under `Metadata/` does not permit changing the original data. |
| DATA-02 | Write transformed datasets to `Data/AnalysisData/` or `Data/IntermediateData/`. Read-only analysis may use an unmodified original when no preparation is needed; do not require a redundant copy. |
| DATA-03 | Document dataset provenance and variable definitions, including units, missing values and source/license information where available. Do not invent missing metadata. |
| DATA-04 | Prefer portable processed-data formats appropriate to the analysis. Preserve received originals and existing readers/writers; format migration needs a concrete reason within scope. |
| DATA-05 | Check the expected schema and relevant data properties before transformations; do not fabricate an expected row count. |
| FILE-01 | Make analytical data/output lookup portable from the project root. Document resources resolve relative to their including source, and skill resources relative to their skill file. Fixed container paths such as `/opt/venv`, discovered executable paths and temporary absolute paths are legitimate infrastructure; do not hardcode a researcher's machine-specific data paths. |
| FILE-02 | Avoid changing the global working directory inside analytical code. Selecting an explicit working directory for a shell command or an isolated test is legitimate. Honor the project's execution-directory configuration. |
| FILE-03 | Preserve established names and paths. Prefer readable portable names for new files; numbering and naming conventions are contextual, not reasons to rename an existing project. |
| FILE-04 | Private administrative workspaces are optional. Their presence, formatting or contents cannot be prerequisites for using the distributed skills or passing a project diagnostic. |
| CODE-01 | Generate reported empirical numbers, tables and figures through the documented pipeline; preserve the connection between outputs and their computational source. |
| CODE-02 | Make stochastic operations reproducible through documented seeds or explicit RNG state. Follow language/tool-specific handling; seeding alone does not prove byte-identical results across platforms. |
| CODE-03 | The documented reproduction path must run without interactive dialogs. Distinguish notebook exploration from its batch execution/export path. |
| CODE-04 | Separate transformations, estimation, I/O and presentation where useful. Keep scientific choices explicit and avoid refactoring beyond scope. |
| ENV-01 | Record R versions/sources through the project's lock mechanism. For Python distinguish direct/runtime requirements from resolved versions, including transitive dependencies where exact restoration is intended. Preserve existing lock tooling and document Python/platform requirements. |
| ENV-02 | Use the selected project environment, including existing container environments; do not install into the host's global library or create a competing environment solely to follow an example. |
| ENV-03 | Include required runtime commands, kernels and plugins as well as imported libraries. Do not add dependencies solely to enforce stylistic preferences or remove packages merely because no import was found. |
| ENV-04 | Modify container configuration only within the requested infrastructure scope. Preserve documented service paths, ports and entry points unless the task requires changing them. |
| ENV-05 | Preserve package caches and user state. Destructive pruning or cleanup is not an automatic repair or reproduction test. |
| COMP-01 | Choose verification proportional to the task and report observed checks, failures and gaps. Successful rendering proves the observed compilation, not scientific validity or publication readiness. |
| COMP-02 | Regenerate analytical outputs through the documented pipeline. Preserve authored assets and use appropriate numerical/visual tolerances; byte identity needs separate evidence. |
| COMP-03 | For the ARTE article's dual presentation, keep pedagogical material available in HTML and the agreed concise PDF presentation. Quarto implements the format-specific behavior; do not impose this design on unrelated publication requests. |
| COMP-04 | Derive reported empirical values from computed objects or generated artifacts when practical, and verify that narrative and displayed outputs refer to the same analysis. |

## Verification stages

| Requested action | Required evidence and limits |
| --- | --- |
| Explain or review | Inspect relevant sources and report findings. Execution and corrections occur only when needed within the requested scope. |
| Edit, or save a verified correction | Check the affected behavior. A requested commit may record a verified repair with an unrelated existing build failure explicitly documented. Do not describe the whole manuscript as passing. |
| Integrate into the main branch | Apply the repository's integration requirements and relevant pipeline checks. Identify any unrelated existing failures; do not silently merge or redefine the acceptance criterion. |
| Freeze or publish a reproducible release | Check the exact intended commit/snapshot, required execution, dependencies, metadata and redistribution constraints. A failed required check blocks that release; an unperformed essential check means readiness is unassessed. Publish only within the user's authorization and verify the external result. |

Dependency checks belong to the environment specialist; indexed-content checks to Git; document execution to Quarto; deposition checks to Zenodo. A local repair, main-branch integration and public release are distinct actions.

## Cache and freeze policy

Inspect the project's actual cache, freeze and pre-render settings before deciding what a render verified. ARTE defaults to local caches with `_freeze/` ignored. Do not enable freeze, delete caches, or change ignore rules merely because a generic example shows them.

If the user chooses distribution of frozen results, Quarto determines the necessary `_freeze` artifacts and Git permits their intentional versioning after reviewing contents and ignore rules. Record that publication from frozen outputs does not itself re-execute the analyses. A requested reproduction audit needs evidence of the intended computations running; it does not require deleting authored `Output/` contents.

See [Quarto execution management](https://quarto.org/docs/projects/code-execution.html#freeze).

## Release provenance

Tie the verified code, data references, dependency records and deposition metadata to the same intended release commit. Inspect metadata from the tagged snapshot, not merely the current working tree or default branch. A changed default branch is not evidence of what is contained in an older tag.

Pushing a tag and publishing a GitHub Release are separate actions. For enabled GitHub-Zenodo archival, verify the release/tag, the metadata at that reference and the resulting Zenodo record/DOI. See [Zenodo release documentation](https://help.zenodo.org/docs/github/archive-software/github-upload/).

## Results passed back to the orchestrator

For each requested check record its scope, evidence/command and raw result, confirmed findings, coverage gaps, contextual dispositions of false positives, and the next action it affects. Use these common assessments:

| Assessment | Meaning |
| --- | --- |
| PASS | The implemented check ran and no relevant confirmed findings remain within its reported coverage. |
| FINDINGS | Confirmed issues or indicators still requiring contextual review remain. Mark whether each blocks the requested next action. |
| INCOMPLETE | A required part could not be checked or tooling failed. Keep the missing evidence visible. |
| NOT_RUN | The check was not executed; state why and whether it is required for the requested next action. |

Interpret raw results per tool; do not infer suite-wide success from exit codes alone:

| Tool | Interpretation |
| --- | --- |
| Git indexed auditor | Exit 0: implemented checks passed; 1: findings requiring correction/contextual review; 2: incomplete coverage or tooling error. |
| TIER auditor | Exit 0: implemented checks passed; 1: findings; 2: coverage/documentation gaps. No code certifies full TIER compliance. |
| ARTE diagnostic | Exit 0: structure/configuration checks passed; 1: errors; 2: incomplete validation. Does not assess publication readiness. |
| Quarto execution | Record command, runtime context and exit code alongside cache/freeze/hooks. Exit 0 does not imply that every analysis was re-executed. |
| Zenodo readiness review | Confirmed critical problems override scores; essential unknowns prevent Ready. State the snapshot and coverage inspected. |

The orchestrator reconciles findings across specialists and reports completed work, unresolved issues and unperformed required checks. Completing a review with findings does not mean the reviewed release is ready. A confirmed blocker for the requested next action takes precedence over a numerical score or a different tool's success.
