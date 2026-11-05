#!/usr/bin/env python3
"""
Auditing Linter for Project TIER Protocol 4.0
Performs deterministic static analysis on research repositories.
Detects hardcoded paths, working directory mutations, raw data writes, and missing metadata.
"""

import sys
import re
import argparse
from pathlib import Path

# Common script extensions
SCRIPT_EXTS = {".R", ".r", ".py", ".do", ".qmd", ".Rmd", ".ipynb"}
DATA_EXTS = {".csv", ".tsv", ".dta", ".sav", ".parquet", ".xlsx", ".rds", ".rda"}

def audit_tier(repo_dir: Path) -> int:
    repo_dir = repo_dir.resolve()
    print(f"Auditing Project TIER 4.0 Compliance in: {repo_dir}\n" + "=" * 60)
    
    violations = []
    warnings = []
    
    # 1. Directory Checks
    expected_dirs = [
        ("Data/InputData", True),
        ("Data/AnalysisData", True),
        ("Data/InputData/Metadata", True),
        ("Scripts/ProcessingScripts", False),
        ("Scripts/AnalysisScripts", False),
        ("Output/Results", True),
    ]
    
    for rel_path, is_strict in expected_dirs:
        d = repo_dir / rel_path
        if not d.exists():
            msg = f"Missing core TIER folder: {rel_path}/"
            if is_strict:
                violations.append(msg)
            else:
                warnings.append(msg)

    # 2. Raw Data Immutability Check (Scripts writing to InputData)
    scripts_dir = repo_dir / "Scripts"
    article_dir = repo_dir / "Article"
    
    scan_dirs = [d for d in [scripts_dir, article_dir] if d.exists()]
    
    write_patterns = [
        re.compile(r'write\.[a-zA-Z0-9_\.]+\s*\([^)]*["\'][^"\']*InputData', re.IGNORECASE),
        re.compile(r'to_csv\s*\([^)]*["\'][^"\']*InputData', re.IGNORECASE),
        re.compile(r'saveRDS\s*\([^)]*["\'][^"\']*InputData', re.IGNORECASE),
        re.compile(r'save\s*\([^)]*["\'][^"\']*InputData', re.IGNORECASE),
        re.compile(r'export\s*\([^)]*["\'][^"\']*InputData', re.IGNORECASE),
    ]
    
    # Hardcoded path patterns
    hardcoded_patterns = [
        (re.compile(r'setwd\s*\('), "[FILE-02] setwd() call detected"),
        (re.compile(r'os\.chdir\s*\('), "[FILE-02] os.chdir() call detected"),
        (re.compile(r'["\'][a-zA-Z]:[\\/][^"\']+'), "[FILE-01] Hardcoded absolute drive letter detected (e.g. C:\\)"),
        (re.compile(r'["\']/(?:home|Users)/[^"\']+'), "[FILE-01] Hardcoded absolute Unix/Mac path detected (e.g. /home/ or /Users/)"),
    ]

    for root_scan in scan_dirs:
        for file in root_scan.rglob("*"):
            if file.suffix in SCRIPT_EXTS and file.is_file():
                rel_file = file.relative_to(repo_dir)
                try:
                    lines = file.read_text(encoding="utf-8", errors="ignore").splitlines()
                except Exception:
                    continue
                
                for line_idx, line in enumerate(lines, start=1):
                    # Check raw data write
                    for wp in write_patterns:
                        if wp.search(line):
                            violations.append(f"[DATA-01] Script attempts to write/save to Data/InputData/ at {rel_file}:{line_idx} -> '{line.strip()}'")
                    
                    # Check hardcoded paths
                    for hp, desc in hardcoded_patterns:
                        if hp.search(line):
                            violations.append(f"{desc} at {rel_file}:{line_idx} -> '{line.strip()}'")

    # 3. Metadata and Codebook Existence Check
    input_data_dir = repo_dir / "Data" / "InputData"
    metadata_dir = input_data_dir / "Metadata"
    
    if input_data_dir.exists():
        raw_files = [f for f in input_data_dir.iterdir() if f.is_file() and f.suffix.lower() in DATA_EXTS]
        if raw_files:
            if not metadata_dir.exists():
                violations.append("[DATA-03] Raw data files exist in Data/InputData/, but Data/InputData/Metadata/ folder is missing.")
            else:
                has_guide = any("datasource" in f.name.lower() for f in metadata_dir.rglob("*.md"))
                has_codebook = any("codebook" in f.name.lower() or "dictionary" in f.name.lower() for f in metadata_dir.rglob("*.md")) or any(f.suffix.lower() in [".csv", ".tsv"] for f in metadata_dir.rglob("*"))
                
                if not has_guide:
                    warnings.append("[DATA-03] No Data Sources Guide found in Data/InputData/Metadata/. Expected 'DataSourcesGuide.md'.")
                if not has_codebook:
                    warnings.append("[DATA-03] No Codebook document found in Data/InputData/Metadata/. Codebook is mandatory for all raw datasets.")

    # 4. Report Results
    print("\nAUDIT SUMMARY:")
    if not violations and not warnings:
        print("  STATUS: 100% COMPLIANT WITH PROJECT TIER PROTOCOL 4.0! :white_check_mark:\n")
        return 0
    
    if warnings:
        print(f"\n  WARNINGS ({len(warnings)}):")
        for w in warnings:
            print(f"  [WARN] {w}")
            
    if violations:
        print(f"\n  VIOLATIONS ({len(violations)}):")
        for v in violations:
            print(f"  [FAIL] {v}")
        print("\nAUDIT FAILED: Please correct the non-compliant items listed above.\n")
        return 1
    else:
        print("\nAUDIT PASSED with non-critical warnings.\n")
        return 0

def main():
    parser = argparse.ArgumentParser(description="Audit repository compliance with Project TIER Protocol 4.0.")
    parser.add_argument("--repo-dir", type=Path, default=Path.cwd(), help="Root directory to audit (default: CWD)")
    args = parser.parse_args()
    code = audit_tier(args.repo_dir)
    sys.exit(code)

if __name__ == "__main__":
    main()
