#!/usr/bin/env python3
"""Read-only ARTE structure/configuration diagnostic. Publication is a requested audit,
not a state that can be inferred from file presence. YAML validation uses PyYAML;
if unavailable, validation is explicitly reported incomplete (exit 2).
"""
import argparse
import json
import shutil
import subprocess
from pathlib import Path

REQUIRED_DIRS = ['Article', 'Data/InputData', 'Data/AnalysisData', 'Scripts/ProcessingScripts', 'Scripts/AnalysisScripts', 'Output/Results']

def inspect_repository(repo_dir=Path('.')):
    root = Path(repo_dir).resolve()
    report = {'architecture': {'present': [], 'missing': []}, 'environments': {}, 'tools': {}, 'metadata': {}, 'detected_mode': '', 'warnings': [], 'errors': []}
    for rel in REQUIRED_DIRS:
        report['architecture']['present' if (root / rel).is_dir() else 'missing'].append(rel)
    for tool in ['quarto', 'docker', 'make', 'git']:
        report['tools'][tool] = 'AVAILABLE' if shutil.which(tool) else 'NOT FOUND'
    if report['tools']['quarto'] == 'NOT FOUND':
        report['errors'].append('Quarto CLI is unavailable; rendering was not checked.')
    else:
        try:
            report['tools']['quarto'] = subprocess.run(['quarto', '--version'], capture_output=True, text=True, check=True, timeout=20).stdout.strip()
        except (OSError, subprocess.SubprocessError):
            report['errors'].append('Quarto version check failed.')
    for key, rel in [('r_renv', 'renv.lock'), ('python_venv', '.venv'), ('python_requirements', 'requirements.txt')]:
        report['environments'][key] = 'FOUND' if (root / rel).exists() else 'NOT FOUND'
    config = root / '_quarto.yml'
    report['metadata']['quarto_yml'] = config.is_file()
    report['metadata']['yaml_validation'] = 'not_run'
    parsed = None
    if not config.is_file():
        report['errors'].append('Missing _quarto.yml.')
    else:
        try:
            import yaml
        except ImportError:
            report['warnings'].append('PyYAML unavailable: configuration syntax was not validated. Use the project tooling environment with PyYAML.')
        else:
            try:
                parsed = yaml.safe_load(config.read_text(encoding='utf-8-sig'))
                if not isinstance(parsed, dict):
                    raise ValueError('configuration must be a YAML mapping')
                report['metadata']['yaml_validation'] = 'passed'
                if 'csl' in parsed:
                    csl_file = root / parsed['csl']
                    report['metadata']['csl'] = 'FOUND' if csl_file.is_file() else 'NOT FOUND'
                    if not csl_file.is_file():
                        report['warnings'].append(f"Referenced CSL style not found: {parsed['csl']}")
            except (yaml.YAMLError, ValueError, OSError, UnicodeError):
                report['metadata']['yaml_validation'] = 'failed'
                report['errors'].append('Invalid or unreadable YAML configuration.')
    if report['architecture']['missing']:
        report['errors'].append('Missing required directories: ' + ', '.join(report['architecture']['missing']))
    chapters = list((root / 'Article').glob('*.qmd'))
    title = str(parsed or {})
    if report['architecture']['missing'] or not config.is_file():
        report['detected_mode'] = 'MODE 1: SCAFFOLD'
    elif len(chapters) <= 1 or 'Article Title Template' in title or 'Author Name' in title:
        report['detected_mode'] = 'MODE 2: ONBOARDING'
    else:
        report['detected_mode'] = 'MODE 3: ACTIVE RESEARCH'
    report['publication_readiness'] = 'NOT ASSESSED: mode 4 requires an explicit publication audit'
    report['scope'] = 'Structure and YAML syntax only; no render, package restore or scientific validation.'
    return report

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--json', action='store_true')
    parser.add_argument('--repo-dir', type=Path, default=Path.cwd())
    args = parser.parse_args()
    report = inspect_repository(args.repo_dir)
    if args.json:
        print(json.dumps(report, indent=2))
    else:
        print('ARTE structure/configuration diagnostic')
        print(report['detected_mode'])
        for level in ['errors', 'warnings']:
            for message in report[level]:
                print(f'[{level.upper()}] {message}')
        print(report['scope'])
        print(report['publication_readiness'])
    return 1 if report['errors'] else (2 if report['warnings'] else 0)

if __name__ == '__main__':
    raise SystemExit(main())
