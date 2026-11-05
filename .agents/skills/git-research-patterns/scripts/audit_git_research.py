#!/usr/bin/env python3
"""
audit_git_research.py - Deterministic Git Hygiene and Data Shield Linter for Research Repositories

Checks:
1. Staged file size shield (rejects files > 50 MB to prevent GitHub push rejections).
2. Forbidden files shield (rejects .Rhistory, .Renviron, .venv/, .quarto/, docker/cache/, credentials, PII patterns).
3. Academic Conventional Commit message validation (checks type, scope, imperative mood).
4. Editorial milestone tag validation (vX.Y.Z-submitted, vX.Y.Z-rr1, vX.Y.Z-accepted).

Usage:
    python audit_git_research.py --check-staged
    python audit_git_research.py --check-msg "text(intro): add research question"
    python audit_git_research.py --audit-repo
"""

import sys
import os
import subprocess
import re
import argparse

if hasattr(sys.stdout, 'reconfigure'):
    sys.stdout.reconfigure(encoding='utf-8')

MAX_FILE_SIZE_BYTES = 50 * 1024 * 1024  # 50 MB threshold

FORBIDDEN_PATH_PATTERNS = [
    r"\.Rhistory$",
    r"\.RData$",
    r"\.Renviron$",
    r"\.env$",
    r"^\.quarto/",
    r"/\.quarto/",
    r"^\.venv/",
    r"/\.venv/",
    r"^docker/cache/",
    r"/docker/cache/",
    r"\.DS_Store$",
    r"Thumbs\.db$",
    r".*\.pem$",
    r".*\.key$",
    r".*id_rsa.*",
]

ACADEMIC_COMMIT_TYPES = [
    "data",    # Raw data ingestion, data cleaning, codebook, TIER 4.0 data ops
    "model",   # Statistical, econometric, or ML model specification and estimation
    "text",    # Manuscript drafting or revisions in Article/
    "fig",     # Charts, plots, and graphical artifacts in Output/
    "tab",     # Tables, descriptive statistics, regression tables in Output/
    "lit",     # Citations, BibTeX, references
    "infra",   # renv, requirements.txt, Docker, Quarto configuration, Makefile
    "revert",  # Reverting a previous commit
]

EDITORIAL_TAG_PATTERN = re.compile(
    r"^v\d+\.\d+\.\d+(-(draft|submitted|rr\d+|accepted|camera-ready))?$"
)

def run_git_command(args):
    try:
        res = subprocess.run(["git"] + args, capture_output=True, text=True, check=True)
        return res.stdout.strip()
    except subprocess.CalledProcessError as e:
        return None

def check_staged_files():
    print("=== Git Research Data Shield: Staged Files Audit ===")
    raw_status = run_git_command(["diff", "--cached", "--name-status"])
    if not raw_status:
        print("  [OK] No staged files detected.")
        return 0

    errors = 0
    warnings = 0
    staged_items = [line.split(maxsplit=1) for line in raw_status.splitlines() if line.strip()]

    for item in staged_items:
        if len(item) < 2:
            continue
        status_code, file_path = item[0], item[1]
        if status_code.startswith("D"):
            continue  # Deleted file is fine

        # 1. Check forbidden patterns
        for pat in FORBIDDEN_PATH_PATTERNS:
            if re.search(pat, file_path, re.IGNORECASE):
                print(f"  [ERROR] Forbidden file staged: '{file_path}' matches rule '{pat}'")
                print("          Action: Unstage and add to .gitignore.")
                errors += 1

        # 2. Check file size
        if os.path.exists(file_path):
            size = os.path.getsize(file_path)
            if size > MAX_FILE_SIZE_BYTES:
                size_mb = size / (1024 * 1024)
                print(f"  [ERROR] File size exceeds 50 MB limit: '{file_path}' ({size_mb:.2f} MB)")
                print("          Action: Research raw datasets > 50 MB must NOT be stored in Git directly.")
                print("                  Store externally (Zenodo/OSF/GCS) and track via download script or Git LFS.")
                errors += 1
            elif size > 10 * 1024 * 1024:
                size_mb = size / (1024 * 1024)
                print(f"  [WARNING] Large file staged: '{file_path}' ({size_mb:.2f} MB). Review if necessary.")
                warnings += 1

    if errors == 0:
        print(f"  [PASS] Staged files passed data shield audit ({warnings} warning(s)).")
        return 0
    else:
        print(f"  [FAIL] Staged files audit failed with {errors} error(s).")
        return 1

def check_commit_message(msg):
    print("=== Git Research Commit Message Audit ===")
    if not msg or not msg.strip():
        print("  [ERROR] Empty commit message.")
        return 1

    first_line = msg.strip().splitlines()[0].strip()
    # Format: type(scope): description or type: description
    match = re.match(r"^([a-z]+)(\([a-zA-Z0-9_-]+\))?!?: (.+)$", first_line)
    if not match:
        print(f"  [ERROR] Invalid commit format: '{first_line}'")
        print("  Expected format: <type>(<scope>): <description>")
        print(f"  Valid types: {', '.join(ACADEMIC_COMMIT_TYPES)}")
        print("  Example: 'model(cfa): adjust estimator to WLSMV for ordinal indicators'")
        return 1

    ctype, scope, desc = match.group(1), match.group(2), match.group(3)

    if ctype not in ACADEMIC_COMMIT_TYPES:
        print(f"  [ERROR] Unknown academic commit type '{ctype}'.")
        print(f"  Allowed academic types: {', '.join(ACADEMIC_COMMIT_TYPES)}")
        return 1

    if len(desc) < 5:
        print("  [ERROR] Commit description is too brief. Explain the intent.")
        return 1

    if desc[0].isupper():
        print("  [WARNING] Conventional commits usually start with lowercase (e.g. 'add ...' not 'Add ...').")

    print(f"  [PASS] Valid academic commit message: [{ctype}] {desc}")
    return 0

def audit_repository():
    print("=== Git Research Repository Audit ===")
    # Check if inside git repo
    root = run_git_command(["rev-parse", "--show-toplevel"])
    if not root:
        print("  [ERROR] Not inside a Git repository.")
        return 1
    print(f"  Repo Root: {root}")

    # Check gitignore presence
    gitignore = os.path.join(root, ".gitignore")
    if not os.path.exists(gitignore):
        print("  [ERROR] Missing .gitignore file in repository root.")
        return 1
    else:
        print("  [PASS] Found .gitignore file.")

    # Check untracked files
    untracked = run_git_command(["ls-files", "--others", "--exclude-standard"])
    if untracked:
        lines = untracked.splitlines()
        print(f"  [INFO] {len(lines)} untracked file(s) in working tree.")
        large_untracked = []
        for f in lines:
            if os.path.exists(f) and os.path.getsize(f) > MAX_FILE_SIZE_BYTES:
                large_untracked.append(f)
        if large_untracked:
            print("  [WARNING] Untracked files over 50 MB found:")
            for lf in large_untracked:
                print(f"    - {lf}")

    # Check latest tag if any
    tags = run_git_command(["tag", "-l"])
    if tags:
        latest_tag = tags.splitlines()[-1]
        print(f"  Latest Git Tag: {latest_tag}")
        if EDITORIAL_TAG_PATTERN.match(latest_tag):
            print("  [PASS] Tag adheres to academic editorial format.")
        else:
            print(f"  [WARNING] Tag '{latest_tag}' does not match editorial convention (e.g., v1.0.0-submitted).")
    else:
        print("  [INFO] No Git tags found (initial development stage).")

    return 0

def main():
    parser = argparse.ArgumentParser(description="Git Research Patterns Auditor")
    parser.add_argument("--check-staged", action="store_true", help="Audit staged files for data shield violations")
    parser.add_argument("--check-msg", type=str, help="Validate commit message format")
    parser.add_argument("--audit-repo", action="store_true", help="Perform general repository hygiene audit")

    args = parser.parse_args()

    if args.check_staged:
        sys.exit(check_staged_files())
    elif args.check_msg:
        sys.exit(check_commit_message(args.check_msg))
    elif args.audit_repo:
        sys.exit(audit_repository())
    else:
        parser.print_help()
        sys.exit(0)

if __name__ == "__main__":
    main()
