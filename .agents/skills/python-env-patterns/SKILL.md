---
name: python-env-patterns
description: Governs hermetic Python virtual environments (.venv), minimal requirements.txt pinning, and Jupyter/Quarto kernel registration for empirical scientific compendiums. Prevents global pip pollution, transitive dependency bloat, and execution failures in Quarto python chunks.
---

# Python Environment Patterns for Scientific Compendiums

Hermetic Python environment management engineered for reproducible scientific research, polyglot dynamic Quarto compendiums (R + Python), and multi-user or AI-assisted coauthorship.

This skill guarantees **Level 2 of the Reproducibility Spectrum (Adequate Reproducibility)**: isolated execution environments, lightweight dependency specifications, and seamless integration with Quarto's Jupyter rendering engine.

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
- *Remediation:* All package operations must target the project's local virtual environment:
  - Linux/macOS: `.venv/bin/pip`
  - Windows: `.venv\Scripts\pip.exe`

---

### Guardrail 2: The Law of Minimal `requirements.txt` (First-Order Pinning)
In empirical research, the dependency manifest must remain readable, auditable, and maintainable by human coauthors.
- **NEVER use blind `pip freeze > requirements.txt`:** Running `pip freeze` dumps 70+ transitive dependencies, wheel hashes, and operating-system-specific bindings, making the file unreadable and brittle across platforms.
- **Pin only First-Order (Directly Imported) Libraries:** Record only the packages explicitly imported in the project's scripts or notebooks (e.g., `pandas>=2.2.0`, `matplotlib>=3.9.0`), allowing pip's modern resolver to manage underlying sub-dependencies cleanly.

---

### Guardrail 3: Quarto & Jupyter Engine Integration (`ipykernel`)
When Quarto renders documents with `{python}` code chunks or embeds Jupyter notebooks (`.ipynb`), it communicates via Jupyter kernels.
- The project-local `.venv` **must** contain `ipykernel` and `jupyter_client`.
- The agent must register the `.venv` as a local kernel if Quarto fails to discover it:
  ```bash
  .venv/bin/python -m ipykernel install --user --name=arte-env --display-name="Python (ARTE)"
  ```

---

### Guardrail 4: Template Independence (No Hardcoded Packages)
This skill governs the **environment lifecycle**, not specific libraries:
- In the ARTE meta-article, `requirements.txt` contains the demo dependencies (`pandas`, `matplotlib`, `seaborn`, `statsmodels`).
- In a clean starter repository (`starter` branch), `requirements.txt` starts minimal or empty, containing only the packages chosen by the new researcher.
- The agent must never mandate specific machine learning or statistical packages for projects that do not require them.

---

## 3. Operational Modes

### Mode 1: Virtual Environment Initialization & Kernel Setup
Use when setting up Python for a new or cloned compendium:
1. Create the local virtual environment:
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
1. Install package into the project-local `.venv`:
   ```bash
   .venv/bin/pip install <package_name>
   ```
2. Test import and functionality in the analysis script:
   ```python
   import package_name
   ```
3. Verify that the compendium renders completely:
   ```bash
   quarto render
   ```
4. Upon successful rendering (exit code 0), append the first-order dependency to `requirements.txt` with a minimum version constraint:
   ```text
   package_name>=X.Y.Z
   ```
5. Commit using the academic commit format:
   ```bash
   git add requirements.txt Scripts/AnalysisScripts/02_analysis.py
   git commit -m "infra(pyenv): add package_name>=X.Y.Z for exploratory analysis"
   ```

---

### Mode 3: Environment Restoration on a New Machine
Use when a collaborator or CI/CD runner sets up the Python environment from scratch:
1. Ensure `.venv` exists (create if missing via Mode 1).
2. Install all pinned project dependencies in batch:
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
1. Scan all `.py`, `.ipynb`, and `.qmd` files for actual `import` statements.
2. Cross-reference imported packages against `requirements.txt`.
3. Remove any packages from `requirements.txt` that were installed during preliminary explorations but are no longer used in final analysis scripts.

---

## 4. Matrix of Anti-Patterns & Remediations

| Anti-Pattern | Severity | Why it Fails | Required Remediation |
| :--- | :---: | :--- | :--- |
| **Global `pip install`** | Critical | Pollutes host system; breaks collaborator portability. | Always prefix with path to local venv: `.venv/bin/pip install`. |
| **`pip freeze > requirements.txt`** | High | Dumps 80+ platform-specific transitive sub-dependencies. | Keep `requirements.txt` lean; pin only direct first-order imports. |
| **Missing `ipykernel` in `.venv`** | High | Quarto cannot execute `{python}` chunks or `.ipynb` embeds. | Install `ipykernel` in `.venv` and register kernel. |
| **Committing `.venv/` to Git** | Critical | Bloats Git repository with gigabytes of OS-specific binaries. | Add `.venv/` to `.gitignore`. Remove from Git cache: `git rm -r --cached .venv`. |
| **Hardcoding Local Paths** | High | Fails on any other machine (`sys.path.append('C:/Users/...')`). | Use relative imports or `pathlib.Path(__file__).resolve()`. |

---

## 5. Guardrail Matrix Mapping

This skill strictly enforces the following guardrails from [`Adm/GUARDRAILS_MATRIX.md`](file:///c:/Github/arte/Adm/GUARDRAILS_MATRIX.md):
- **[ENV-01]** Package Snapshot Freezing (`requirements.txt` records all first-order dependencies).
- **[PROJ-01]** Relative Paths Only (scripts must resolve paths relative to repository root).
- **[COMP-01]** Sovereign Build Command (`quarto render = 0` validates Python execution).
- **[COMP-02]** Regenerable Outputs (guarantees Python figures/tables can be regenerated from scratch).
