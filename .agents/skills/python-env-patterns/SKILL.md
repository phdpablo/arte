---
name: python-env-patterns
description: Manage project Python environments, direct/runtime requirements, resolved package records and Jupyter/Quarto kernels. Use for requested package setup, restoration, dependency changes or import diagnostics. Preserve the existing host or container environment and report limits of version/platform reproducibility.
---

**ARTE integration:** When used in the ARTE suite, apply the [shared policy](../arte-protocol/references/shared-policy.md) for authority, domain ownership, path contexts, verification stages and reporting. Consult only the relevant specialists; generic examples do not override project decisions.

# Python Environment Patterns for Scientific Compendiums

Hermetic Python environment management engineered for reproducible scientific research, polyglot dynamic Quarto compendiums (R + Python), and multi-user or AI-assisted coauthorship.

This skill supports isolated Python execution and documented dependencies. Exact restoration also depends on the resolved package versions, Python version, system libraries and platform; a virtual environment alone is not a reproducibility guarantee. Respect read-only requests and perform installation, kernel registration, commits and publication only within the requested scope.

---

## 1. When to Use This Skill

Activate this skill whenever:
- Initializing or activating a project-local Python virtual environment (`.venv`).
- Installing, upgrading, or auditing Python packages for data processing or empirical modeling.
- Connecting the Python virtual environment to Quarto and Jupyter (`ipykernel`).
- Maintaining or pruning the project's canonical `requirements.txt`.
- Diagnosing Python import errors (`ModuleNotFoundError`, `ImportError`) during compendium rendering.
- Restoring Python dependencies on a collaborator's machine or clean container.

---

## 2. Core Scientific Guardrails

### Guardrail 1: The `.venv` Containment Shield (Ban on Global Pip)
- **STRICT PROHIBITION:** Never run global `pip install <package>` or `python -m pip install` against the host operating system's root Python.
- *Why:* Global installation pollutes the researcher's system, creates hidden dependency conflicts across unrelated projects, and produces unreplicable scripts that fail on fresh machines.
- *Remediation:* Use the existing project environment. In the ARTE container this is `/opt/venv`; on the host it is usually `.venv`. Do not create a competing environment just because its directory has a different name. Host examples:
  - Linux/macOS: `.venv/bin/pip`
  - Windows: `.venv\Scripts\pip.exe`

---

### Guardrail 2: The Law of Minimal `requirements.txt` (First-Order Pinning)
In empirical research, the dependency manifest must remain readable, auditable, and maintainable by human coauthors.
- Keep `requirements.txt` as a readable direct-dependency manifest, including runtime tools used by commands, kernels and plugins. A lower bound such as `pandas>=2.2.0` is a compatibility range, not an exact version pin.
- Preserve any existing lock/resolution mechanism. For an exact restoration target, also record the resolved environment, including transitive versions, in a separate lock file. In a pip-only project, a snapshot such as `python -m pip freeze > requirements-lock.txt` from the verified project environment can serve this purpose. Record Python/platform requirements; such a snapshot is platform-specific and is not a universal cross-platform lock.
- Restore from the documented lock when available. Do not generate or change the current project's lock or package set during a read-only review.

---

### Guardrail 3: Quarto & Jupyter Engine Integration (`ipykernel`)
Quarto Jupyter execution uses the selected kernel. Embedding an already executed notebook does not itself require executing it again; follow the project pre-render/execution configuration.
- For requested notebook execution, the selected environment must provide the required kernel/runtime, including `ipykernel` and `jupyter_client` for Python. Incorporating already executed outputs does not require registering another kernel.
- If discovery fails during requested setup, register the selected environment using its Python executable. The following is a host Unix example; use `/opt/venv/bin/python` in the container or `.venv\Scripts\python.exe` on Windows:
  ```bash
  .venv/bin/python -m ipykernel install --user --name=arte-env --display-name="Python (ARTE)"
  ```

---

### Guardrail 4: Template Independence (No Hardcoded Packages)
This skill governs the **environment lifecycle**, not specific libraries:
- In any repository, direct/runtime requirements come from its actual analyses and execution tooling. The article's demonstrations do not define dependencies for other projects.
- In a clean starter repository (`starter` branch), `requirements.txt` starts minimal or empty, containing only the packages chosen by the new researcher.
- Do not mandate an analytical package or method unless required by the project or requested by the researcher.

---

## 3. Operational Modes

Commands below using `.venv/bin/` illustrate a Unix host environment. Substitute the existing selected interpreter (and its `-m pip`) on Windows or in a container; never create `.venv` inside `/opt/venv` workflows merely to copy an example.

### Mode 1: Virtual Environment Initialization & Kernel Setup
Use when setting up Python for a new or cloned compendium:
1. Inspect the selected Python environment first; create a host-local virtual environment only if needed:
   ```bash
   # Unix/macOS:
   python3 -m venv .venv
   # Windows:
   python -m venv .venv
   ```
2. Upgrade basic packaging tools:
   ```bash
   .venv/bin/pip install --upgrade pip setuptools wheel
   ```
3. Install Quarto execution bridge:
   ```bash
   .venv/bin/pip install ipykernel jupyter-client
   ```
4. Verify that `.gitignore` ignores `.venv/`, `__pycache__/`, and `.ipynb_checkpoints/`.

---

### Mode 2: Adding a Dependency & Safe Manifest Update
Use when a Python script or notebook requires a new library:
1. Install the requested package into the selected project/container environment (host example):
   ```bash
   .venv/bin/pip install <package_name>
   ```
2. Test import and functionality in the analysis script:
   ```python
   import package_name
   ```
3. Run the relevant import/analysis checks; render the compendium when the change affects its execution and that execution is within scope:
   ```bash
   quarto render
   ```
4. After relevant checks, update the direct manifest and the existing resolved lock mechanism. Example direct requirement:
   ```text
   package_name>=X.Y.Z
   ```
5. Report the dependency and lock changes. Only if the user requested a commit, use the academic commit format:
   ```bash
   git add requirements.txt Scripts/AnalysisScripts/02_analysis.py
   git commit -m "infra(pyenv): add package_name>=X.Y.Z for exploratory analysis"
   ```

---

### Mode 3: Environment Restoration on a New Machine
Use when a collaborator or CI/CD runner sets up the Python environment from scratch:
1. Use the documented project/container environment; initialize a host-local environment only when absent and requested.
2. Restore from the documented resolved lock if present (for example, `-r requirements-lock.txt`). Otherwise install the direct manifest, explicitly noting that ranges may resolve to newer versions:
   ```bash
   .venv/bin/pip install -r requirements.txt
   ```
3. Verify environment health:
   ```bash
   .venv/bin/python -c "import sys; print('Python runtime verified:', sys.executable)"
   ```

---

### Mode 4: Dependency Pruning & Hygiene Audit
Use before finalizing an article or submitting to a journal:
1. Inspect imports in scripts/notebooks AND commands in `_quarto.yml`, Dockerfiles, Makefiles, launchers, kernels and plugins.
2. Cross-reference all runtime requirements against the manifests and lock files.
3. Remove a dependency only after confirming that neither analysis nor execution tooling needs it, and only when changes are requested. Explain uncertain cases instead of deleting them.

---

## 4. Matrix of Anti-Patterns & Remediations

| Anti-Pattern | Severity | Why it Fails | Required Remediation |
| :--- | :---: | :--- | :--- |
| **Global `pip install`** | Critical | Pollutes host system; breaks collaborator portability. | Use the selected environment's interpreter with `-m pip`; preserve `/opt/venv` in containers. |
| **`pip freeze > requirements.txt`** | High | Dumps 80+ platform-specific transitive sub-dependencies. | Keep `requirements.txt` to direct/runtime requirements; store exact resolved versions separately. |
| **Missing kernel for requested execution** | High | Python notebook/chunk execution may fail. Already executed embeds do not inherently need reexecution. | Check the selected kernel/environment; install/register only within the requested setup scope. |
| **Committing `.venv/` to Git** | Critical | Bloats Git repository with gigabytes of OS-specific binaries. | Add `.venv/` to `.gitignore`. If explicitly requested, remove only the tracked environment paths from the index while preserving local files. |
| **Hardcoding Local Paths** | High | Fails on any other machine (`sys.path.append('C:/Users/...')`). | Use relative imports or `pathlib.Path(__file__).resolve()`. |

---

## 5. Shared policy responsibilities

Apply the [shared policy](../arte-protocol/references/shared-policy.md):
- **ENV-01:** Distinguish direct/runtime requirements from resolved versions and document Python/platform requirements.
- **ENV-02 / ENV-03:** Preserve the selected environment and include runtime tools; do not add dependencies solely for style or prune by imports alone.
- **FILE-01:** Distinguish analytical paths, source-relative document resources and legitimate infrastructure paths.
- **COMP-01 / COMP-02:** Report affected import/analysis checks and full-build status separately, including what was not executed.

A verified dependency repair can be recorded in a requested commit with an unrelated existing build failure documented. Integration and publication use their own acceptance checks.
