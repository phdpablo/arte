#!/usr/bin/env python3
"""Limited static checks of TIER paths and metadata; never executes target code.

Python: literal/assigned paths, Path joins, common file writes/removals, notebook
code cells. R and other script formats: conservative literal-path heuristics.
Dynamic paths, aliases, external helpers and runtime behavior require review.
"""
import argparse
import ast
import json
import posixpath
import re
from pathlib import Path

SCRIPT_EXTS = {'.r', '.py', '.do', '.qmd', '.rmd', '.ipynb'}
DATA_EXTS = {'.csv', '.tsv', '.dta', '.sav', '.parquet', '.xlsx', '.rds', '.rda'}
WRITE_METHODS = {'to_csv', 'to_parquet', 'to_excel', 'to_json', 'write_text', 'write_bytes', 'unlink', 'rmdir', 'touch', 'mkdir'}
PATH_FUNCTIONS = {'Path', 'PurePath', 'PurePosixPath', 'PureWindowsPath', 'pathlib.Path', 'os.path.join'}

def protected(value):
    parts = posixpath.normpath(value.replace('\\', '/')).lower().split('/')
    return 'inputdata' in parts and parts[parts.index('inputdata') + 1:parts.index('inputdata') + 2] != ['metadata']

class PythonPaths(ast.NodeVisitor):
    def __init__(self):
        self.values = {}
        self.findings = []
        self.unresolved = 0

    def name(self, node):
        return ast.unparse(node)

    def paths(self, node):
        if isinstance(node, ast.Constant) and isinstance(node.value, str):
            return {node.value}
        if isinstance(node, ast.Name):
            return self.values.get(node.id, set())
        if isinstance(node, ast.BinOp) and isinstance(node.op, (ast.Div, ast.Add)):
            sep = '/' if isinstance(node.op, ast.Div) else ''
            return {a + sep + b for a in self.paths(node.left) for b in self.paths(node.right)}
        if isinstance(node, ast.IfExp):
            return self.paths(node.body) | self.paths(node.orelse)
        if isinstance(node, ast.JoinedStr):
            parts = ['']
            for item in node.values:
                values = self.paths(item.value) if isinstance(item, ast.FormattedValue) else self.paths(item)
                if not values:
                    values = {'<dynamic>'}
                parts = [a + b for a in parts for b in values]
            return set(parts)
        if isinstance(node, ast.Call):
            name = self.name(node.func)
            if name in PATH_FUNCTIONS or name.endswith('.joinpath'):
                parts = [self.paths(a) for a in node.args]
                if name.endswith('.joinpath'):
                    parts.insert(0, self.paths(node.func.value))
                result = {''}
                for values in parts:
                    if not values:
                        return set()
                    result = {a + ('/' if a else '') + b for a in result for b in values}
                return result
            if name == 'str' and node.args:
                return self.paths(node.args[0])
            if name.endswith(('.resolve', '.absolute')):
                return self.paths(node.func.value)
        return set()

    def visit_Assign(self, node):
        for target in node.targets:
            if isinstance(target, ast.Name):
                self.values[target.id] = self.paths(node.value)
        self.generic_visit(node)

    def visit_AnnAssign(self, node):
        if isinstance(node.target, ast.Name) and node.value:
            self.values[node.target.id] = self.paths(node.value)
        self.generic_visit(node)

    def visit_FunctionDef(self, node):
        previous = self.values.copy()
        for arg in [*node.args.posonlyargs, *node.args.args, *node.args.kwonlyargs]:
            self.values.pop(arg.arg, None)
        for statement in node.body:
            self.visit(statement)
        self.values = previous

    visit_AsyncFunctionDef = visit_FunctionDef

    def visit_Call(self, node):
        name = self.name(node.func)
        method = name.rsplit('.', 1)[-1]
        candidates = []
        if isinstance(node.func, ast.Attribute) and method in {'rename', 'replace'} and self.paths(node.func.value):
            candidates = [node.func.value, *node.args[:1], *[k.value for k in node.keywords if k.arg in {'target', 'dst'}]]
        elif isinstance(node.func, ast.Attribute) and method in WRITE_METHODS:
            if method.startswith('to_'):
                candidates = node.args[:1] + [k.value for k in node.keywords if k.arg in {'path', 'path_or_buf', 'excel_writer'}]
            else:
                candidates = [node.func.value]
        elif name in {'open', 'io.open'} or method == 'open':
            mode = next((k.value for k in node.keywords if k.arg == 'mode'), None)
            is_path_open = isinstance(node.func, ast.Attribute) and bool(self.paths(node.func.value))
            if mode is None:
                index = 0 if is_path_open else 1
                mode = node.args[index] if len(node.args) > index else ast.Constant(value='r')
            modes = self.paths(mode)
            if not modes or any(any(c in m for c in 'wax+') for m in modes):
                candidates = [node.func.value] if is_path_open else node.args[:1] + [k.value for k in node.keywords if k.arg == 'file']
        elif name in {'os.remove', 'os.unlink', 'os.rmdir', 'shutil.rmtree'}:
            candidates = node.args[:1]
        elif name in {'os.rename', 'os.replace', 'shutil.move'}:
            candidates = node.args[:2]
        elif name in {'shutil.copy', 'shutil.copy2', 'shutil.copyfile'}:
            candidates = node.args[1:2]
        for candidate in candidates:
            values = self.paths(candidate)
            if not values:
                self.unresolved += 1
            if any(protected(p) for p in values):
                self.findings.append((node.lineno, 'write/remove/move targets original InputData'))
        self.generic_visit(node)

def inspect_code(text, python=False):
    findings = []
    unresolved = 0
    if python:
        try:
            tree = ast.parse(text)
        except SyntaxError:
            return [], 1
        visitor = PythonPaths()
        visitor.visit(tree)
        findings += visitor.findings
        unresolved += visitor.unresolved
    else:
        # Heuristic multiline support for common R writes, including here/file.path.
        clean = re.sub(r'(?m)^\s*#.*$', '', text)
        for match in re.finditer(r'\b(?:write[._]\w+|saveRDS|save|export)\s*\([\s\S]{0,1000}?(?:\n\s*\)|\))', clean):
            if 'Metadata' not in match.group() and re.search(r'["\']InputData(?:[/\\][^"\']*)?["\']|["\'][^"\']*[/\\]InputData[/\\]', match.group()):
                findings.append((clean.count('\n', 0, match.start()) + 1, 'possible write to original InputData (heuristic)'))
    for match in re.finditer(r'''(?:setwd|os\.chdir)\s*\(|["'][A-Za-z]:[/\\][^"']+|["']/(?:home|Users)/[^"']+''', text):
        findings.append((text.count('\n', 0, match.start()) + 1, 'working-directory mutation or machine-specific absolute path'))
    return findings, unresolved

def source_blocks(path):
    text = path.read_text(encoding='utf-8-sig')
    if path.suffix.lower() == '.ipynb':
        notebook = json.loads(text)
        python = notebook.get('metadata', {}).get('kernelspec', {}).get('language', 'python').lower() == 'python'
        return [(f'cell {i}', ''.join(cell.get('source', [])), python) for i, cell in enumerate(notebook['cells'], 1) if cell.get('cell_type') == 'code']
    if path.suffix.lower() in {'.qmd', '.rmd'}:
        return [(f'block {i}', m.group(2), m.group(1).lower() == 'python') for i, m in enumerate(re.finditer(r'```\{(python|r)[^}]*\}\s*\n([\s\S]*?)\n```', text, re.I), 1)]
    return [('', text, path.suffix.lower() == '.py')]

def audit_tier(repo_dir):
    repo_dir = repo_dir.resolve()
    errors, warnings = [], []
    for rel in ['Data/InputData', 'Data/AnalysisData', 'Data/InputData/Metadata', 'Scripts/ProcessingScripts', 'Scripts/AnalysisScripts', 'Output/Results']:
        if not (repo_dir / rel).is_dir():
            errors.append(f'Missing core folder: {rel}')
    for directory in [repo_dir / 'Scripts', repo_dir / 'Article']:
        if not directory.is_dir():
            continue
        for path in sorted(directory.rglob('*')):
            if not path.is_file() or path.suffix.lower() not in SCRIPT_EXTS:
                continue
            try:
                for block, text, python in source_blocks(path):
                    findings, unresolved = inspect_code(text, python)
                    errors.extend(f'{path.relative_to(repo_dir)} {block}:{line}: {message}' for line, message in findings)
                    if unresolved:
                        warnings.append(f'{path.relative_to(repo_dir)} {block}: {unresolved} unresolved writes or parse gaps; review manually')
            except (OSError, UnicodeError, ValueError, KeyError, TypeError) as exc:
                errors.append(f'Could not inspect {path.relative_to(repo_dir)}: {type(exc).__name__}')
    raw = repo_dir / 'Data/InputData'
    metadata = raw / 'Metadata'
    if raw.is_dir() and any(p.suffix.lower() in DATA_EXTS for p in raw.iterdir() if p.is_file()):
        meta_files = [p for p in metadata.rglob('*') if p.is_file()] if metadata.exists() else []
        names = [p.name.lower() for p in meta_files]
        has_sources_guide = any('datasource' in n for n in names)
        if not has_sources_guide:
            for p in meta_files:
                if p.name.lower() == 'readme.md':
                    try:
                        readme_text = p.read_text(encoding='utf-8-sig').lower()
                        if 'data sources' in readme_text or 'fontes de dados' in readme_text:
                            has_sources_guide = True
                            break
                    except (OSError, UnicodeError):
                        pass
        if not has_sources_guide:
            warnings.append('Data Sources Guide missing')
        if not any('codebook' in n or 'dictionary' in n for n in names):
            warnings.append('Codebook missing')
    for message in errors:
        print('[FAIL]', message)
    for message in warnings:
        print('[REVIEW]', message)
    print(f'Static checks: {len(errors)} findings; {len(warnings)} coverage/documentation warnings.')
    print('Limited static inspection; no execution, dataflow proof, or full TIER certification.')
    return 1 if errors else (2 if warnings else 0)

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--repo-dir', type=Path, default=Path.cwd())
    return audit_tier(parser.parse_args().repo_dir)

if __name__ == '__main__':
    raise SystemExit(main())
