#!/usr/bin/env python3
"""Read-only heuristic checks of indexed blobs; findings never expose secret values."""
import argparse
import re
import subprocess
import sys
from pathlib import Path, PurePosixPath

MAX_FILE_SIZE_BYTES = 50 * 1024 * 1024
MAX_CONTENT_BYTES = 2 * 1024 * 1024
ACADEMIC_COMMIT_TYPES = {'data', 'model', 'text', 'fig', 'tab', 'lit', 'infra', 'revert'}
EDITORIAL_TAG_PATTERN = re.compile(r'^v\d+\.\d+\.\d+(-(draft|submitted|rr\d+|accepted|camera-ready))?$')
FORBIDDEN_PATH_PATTERNS = [r'(^|/)\.R(history|Data|environ)$', r'(^|/)\.(quarto|venv|Rproj\.user)/', r'(^|/)__pycache__/', r'(^|/)docker/cache/', r'(^|/)Adm/', r'(^|/)(\.DS_Store|Thumbs\.db)$', r'\.(pem|key|secret|token)$', r'(^|/)(id_rsa|id_ed25519|credentials\.json)(\.|$)']
IGNORE_PROBES = ['.Renviron', '.env', '.env.production', '.venv/probe', '.quarto/probe', 'docker/cache/probe']
CONTENT_RULES = [
    ('private key', re.compile(r'-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----')),
    ('credential assignment', re.compile(r'''(?im)^\s*["']?(?:[\w-]*[_-])?(?:api[_-]?key|token|secret|password|passwd)["']?\s*[:=]\s*["']?([A-Za-z0-9_./+\-=]{8,})''')),
    ('email address', re.compile(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b')),
    ('sensitive field name', re.compile(r'(?im)^[^\n]*\b(?:patient[_ -]?id|social[_ -]?security|ssn|cpf)\b[^\n]*$')),
]

def git(*args, cwd=None):
    return subprocess.run(['git', *args], cwd=cwd, capture_output=True, check=True).stdout

def repository_root():
    return Path(git('rev-parse', '--show-toplevel').decode('utf-8').strip())

def forbidden(path):
    name = PurePosixPath(path).name.lower()
    if name == '.env' or name.startswith('.env.'):
        if name not in {'.env.example', '.env.template', '.env.sample'}:
            return True
    return any(re.search(pattern, path, re.I) for pattern in FORBIDDEN_PATH_PATTERNS)

def check_staged_files():
    root = repository_root()
    paths = git('diff', '--cached', '--name-only', '--diff-filter=ACMRT', '-z', cwd=root).split(b'\0')
    paths = [p.decode('utf-8', errors='surrogateescape') for p in paths if p]
    if not paths:
        print('No staged files. No content was inspected.')
        return 0
    errors, warnings = 0, 0
    for path in paths:
        if forbidden(path):
            print(f'[FAIL] Forbidden staged path: {path!r}')
            errors += 1
        mode = git('ls-files', '--stage', '-z', '--', path, cwd=root).split(b' ', 1)[0]
        if mode == b'160000':
            print(f'[WARN] Submodule not inspected: {path!r}')
            warnings += 1
            continue
        size = int(git('cat-file', '-s', f':{path}', cwd=root))
        if size > MAX_FILE_SIZE_BYTES:
            print(f'[FAIL] Indexed blob exceeds 50 MiB: {path!r} ({size} bytes)')
            errors += 1
            continue
        if size > MAX_CONTENT_BYTES:
            print(f'[WARN] Content scan skipped above 2 MiB: {path!r}')
            warnings += 1
            continue
        blob = git('show', f':{path}', cwd=root)
        if b'\0' in blob:
            print(f'[WARN] Binary content requires separate review: {path!r}')
            warnings += 1
            continue
        try:
            text = blob.decode('utf-8-sig')
        except UnicodeDecodeError:
            print(f'[WARN] Non-UTF-8 content not inspected: {path!r}')
            warnings += 1
            continue
        for title, pattern in CONTENT_RULES:
            match = pattern.search(text)
            if match:
                line = text.count('\n', 0, match.start()) + 1
                print(f'[REVIEW] Possible {title}: {path!r}:{line} (value redacted)')
                errors += 1
    print(f'Indexed audit: {len(paths)} files; {errors} blocking/review findings; {warnings} coverage warnings.')
    print('Heuristic scan only. Review context before committing or publishing.')
    return 1 if errors else (2 if warnings else 0)

def check_commit_message(message):
    first = message.strip().splitlines()[0] if message.strip() else ''
    match = re.fullmatch(r'([a-z]+)(\([a-zA-Z0-9_-]+\))?!?: (.+)', first)
    if not match or match.group(1) not in ACADEMIC_COMMIT_TYPES or len(match.group(3)) < 5:
        print('[FAIL] Expected academic type(scope): meaningful description.')
        return 1
    print('[PASS] Academic commit format. Methodological intent still requires review.')
    return 0

def audit_repository():
    root = repository_root()
    errors = 0
    if not (root / '.gitignore').is_file():
        print('[FAIL] Missing .gitignore.')
        return 1
    for probe in IGNORE_PROBES:
        result = subprocess.run(['git', 'check-ignore', '--no-index', '-q', '--', probe], cwd=root, capture_output=True)
        if result.returncode == 1:
            print(f'[FAIL] .gitignore does not exclude: {probe}')
            errors += 1
        elif result.returncode != 0:
            raise RuntimeError('git check-ignore failed')
    tags = git('tag', '--sort=-version:refname', cwd=root).decode('utf-8').splitlines()
    if tags and not EDITORIAL_TAG_PATTERN.fullmatch(tags[0]):
        print('[WARN] Latest tag does not use the optional editorial convention.')
    print('Repository audit checks ignore rules; use --check-staged to inspect indexed content.')
    return 1 if errors else 0

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument('--check-staged', action='store_true')
    mode.add_argument('--check-msg')
    mode.add_argument('--audit-repo', action='store_true')
    args = parser.parse_args()
    try:
        if args.check_staged:
            return check_staged_files()
        if args.check_msg is not None:
            return check_commit_message(args.check_msg)
        return audit_repository()
    except (OSError, ValueError, subprocess.CalledProcessError, RuntimeError) as exc:
        print(f'[ERROR] Audit incomplete: {type(exc).__name__}', file=sys.stderr)
        return 2

if __name__ == '__main__':
    raise SystemExit(main())
