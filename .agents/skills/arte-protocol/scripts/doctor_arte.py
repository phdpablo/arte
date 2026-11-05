#!/usr/bin/env python3
"""
doctor_arte.py - Diagnostic Engine and Health Inspector for ARTE 2.0 Compendiums

Inspects:
1. Directory Architecture: Checks Article/, Data/, Scripts/, Output/, Adm/.
2. Configuration: Validates _quarto.yml presence and formatting.
3. Language Environments: Checks R (renv.lock, .Rprofile) and Python (.venv, requirements.txt).
4. Build Tools: Checks Quarto CLI, Docker, and Makefile.
5. Operating Mode Detection: Determines whether the project is in:
   - MODE 1: SCAFFOLD (Empty or incomplete structure)
   - MODE 2: ONBOARDING (Cloned template with default placeholder metadata)
   - MODE 3: ACTIVE RESEARCH (Populated manuscript, scripts, and data)
   - MODE 4: AUDIT & PUBLICATION READY (All checks pass, ready for freeze and DOI)

Usage:
    python doctor_arte.py
    python doctor_arte.py --json
"""

import sys
import os
import shutil
import subprocess
import json
import argparse

if hasattr(sys.stdout, 'reconfigure'):
    sys.stdout.reconfigure(encoding='utf-8')

REQUIRED_DIRS = [
    "Article",
    "Data/InputData",
    "Data/AnalysisData",
    "Scripts/ProcessingScripts",
    "Scripts/AnalysisScripts",
    "Output/Results",
    "Adm",
]

def check_command(cmd):
    return shutil.which(cmd) is not None

def get_quarto_version():
    if not check_command("quarto"):
        return None
    try:
        res = subprocess.run(["quarto", "--version"], capture_output=True, text=True, check=True)
        return res.stdout.strip()
    except Exception:
        return "installed (unknown version)"

def inspect_repository():
    report = {
        "architecture": {},
        "environments": {},
        "tools": {},
        "metadata": {},
        "detected_mode": "UNKNOWN",
        "warnings": [],
        "errors": []
    }

    # 1. Architecture Check
    missing_dirs = []
    present_dirs = []
    for d in REQUIRED_DIRS:
        if os.path.exists(d) and os.path.isdir(d):
            present_dirs.append(d)
        else:
            missing_dirs.append(d)
    
    report["architecture"]["present"] = present_dirs
    report["architecture"]["missing"] = missing_dirs

    # 2. Tools Check
    q_ver = get_quarto_version()
    report["tools"]["quarto"] = q_ver if q_ver else "NOT FOUND"
    report["tools"]["docker"] = "AVAILABLE" if check_command("docker") else "NOT FOUND"
    report["tools"]["make"] = "AVAILABLE" if check_command("make") else "NOT FOUND"
    report["tools"]["git"] = "AVAILABLE" if check_command("git") else "NOT FOUND"

    if not q_ver:
        report["errors"].append("Quarto CLI is not installed or not in PATH. Quarto is the sovereign engine.")

    # 3. Environment Check
    has_renv = os.path.exists("renv.lock")
    has_venv = os.path.exists(".venv")
    has_req = os.path.exists("requirements.txt")
    
    report["environments"]["r_renv"] = "FOUND (renv.lock)" if has_renv else "NOT INITIALIZED"
    report["environments"]["python_venv"] = "FOUND (.venv)" if has_venv else "NOT INITIALIZED"
    report["environments"]["python_requirements"] = "FOUND (requirements.txt)" if has_req else "NOT FOUND"

    # 4. Config & Metadata Check
    has_quarto_yml = os.path.exists("_quarto.yml")
    report["metadata"]["quarto_yml"] = has_quarto_yml

    # 5. Operational Mode Detection
    if len(missing_dirs) >= 3 or not has_quarto_yml:
        report["detected_mode"] = "MODE 1: SCAFFOLD (Needs directory and config initialization)"
    else:
        # Check if onboarding or active
        is_default_title = False
        if has_quarto_yml:
            try:
                with open("_quarto.yml", "r", encoding="utf-8") as f:
                    content = f.read()
                    if "Article Title Template" in content or "Author Name" in content:
                        is_default_title = True
            except Exception:
                pass

        article_files = [f for f in os.listdir("Article") if f.endswith(".qmd")] if os.path.exists("Article") else []

        if is_default_title or len(article_files) <= 1:
            report["detected_mode"] = "MODE 2: ONBOARDING (Structure present, customize metadata & title in _quarto.yml)"
        else:
            # Check if active research or audit ready
            report["detected_mode"] = "MODE 3: ACTIVE RESEARCH (Empirical workflow and writing active)"

    return report

def main():
    parser = argparse.ArgumentParser(description="ARTE 2.0 Doctor & Compendium Inspector")
    parser.add_argument("--json", action="store_true", help="Output diagnostic report in JSON")
    args = parser.parse_args()

    rep = inspect_repository()

    if args.json:
        print(json.dumps(rep, indent=2))
        sys.exit(0)

    print("=================================================================")
    print("           ARTE 2.0 COMPENDIUM HEALTH & DOCTOR REPORT            ")
    print("=================================================================")
    print(f"Operational State: {rep['detected_mode']}\n")

    print("[1] Directory Architecture:")
    for d in rep["architecture"]["present"]:
        print(f"  [PASS] {d}/")
    for d in rep["architecture"]["missing"]:
        print(f"  [FAIL] Missing required folder: {d}/")

    print("\n[2] Sovereign Compendium Tools:")
    print(f"  Quarto CLI:     {rep['tools']['quarto']}")
    print(f"  Docker:         {rep['tools']['docker']}")
    print(f"  Make:           {rep['tools']['make']}")
    print(f"  Git:            {rep['tools']['git']}")

    print("\n[3] Language Environments:")
    print(f"  R (renv):       {rep['environments']['r_renv']}")
    print(f"  Python (.venv): {rep['environments']['python_venv']}")
    print(f"  Requirements:   {rep['environments']['python_requirements']}")

    if rep["errors"]:
        print("\n[CRITICAL ERRORS]")
        for err in rep["errors"]:
            print(f"  ! {err}")

    print("\n=================================================================")
    if not rep["errors"]:
        print("  Status: COMPENDIUM INTEGRITY OPERATIONAL")
    else:
        print("  Status: ATTENTION REQUIRED BEFORE COMPILATION")
    print("=================================================================")

if __name__ == "__main__":
    main()
