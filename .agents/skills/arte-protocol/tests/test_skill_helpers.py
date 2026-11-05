"""Behavioral regressions for ARTE skill helpers, using disposable local fixtures."""
import importlib.util
import json
import os
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

SKILLS = Path(__file__).resolve().parents[2]
# Explicit product membership: local review utilities are outside this suite.
SUITE_SKILLS = (
    'arte-protocol', 'tier-protocol', 'git-research-patterns',
    'python-env-patterns', 'renv-patterns', 'quarto-authoring',
    'r-style-guide', 'tidyverse-patterns', 'python-patterns',
    'critical-code-reviewer', 'zenodo-publish',
)

def suite_markdown():
    for name in SUITE_SKILLS:
        yield from (SKILLS / name).rglob('*.md')

def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    sys.modules[name] = module
    spec.loader.exec_module(module)
    return module

SCAFFOLD = SKILLS / 'tier-protocol/scripts/scaffold_tier.py'
TIER = SKILLS / 'tier-protocol/scripts/audit_tier.py'
GIT = SKILLS / 'git-research-patterns/scripts/audit_git_research.py'
DOCTOR = SKILLS / 'arte-protocol/scripts/doctor_arte.py'

class HelperTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(prefix='arte-skills-test-')
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.env = dict(os.environ, PYTHONDONTWRITEBYTECODE='1', PYTHONUTF8='1')

    def run_script(self, script, *args):
        return subprocess.run([sys.executable, '-B', '-X', 'utf8', str(script), *map(str, args)], cwd=self.root, env=self.env, capture_output=True, text=True, encoding='utf-8', timeout=60)

    def git(self, *args):
        return subprocess.run(['git', *args], cwd=self.root, capture_output=True, check=True)

    def scaffold(self):
        result = self.run_script(SCAFFOLD, '--target-dir', self.root)
        self.assertEqual(result.returncode, 0, result.stderr)
        return self.root

    def tier_case(self, code, suffix='.py'):
        self.scaffold()
        path = self.root / ('Scripts/ProcessingScripts/fixture' + suffix)
        path.write_text(code, encoding='utf-8')
        return self.run_script(TIER, '--repo-dir', self.root)

    def test_all_skill_metadata(self):
        import re
        import yaml
        for path in (SKILLS / name / 'SKILL.md' for name in SUITE_SKILLS):
            with self.subTest(skill=path.parent.name):
                text = path.read_text(encoding='utf-8')
                self.assertTrue(text.startswith('---\n'))
                metadata = yaml.safe_load(text.split('---', 2)[1])
                self.assertEqual(metadata['name'], path.parent.name)
                self.assertRegex(metadata['name'], r'^[a-z0-9]+(?:-[a-z0-9]+)*$')
                self.assertLessEqual(len(metadata['name']), 64)
                self.assertTrue(0 < len(metadata['description']) <= 1024)
                if 'compatibility' in metadata:
                    self.assertTrue(0 < len(metadata['compatibility']) <= 500)
                self.assertFalse(set(metadata) - {'name', 'description', 'license', 'metadata', 'allowed-tools', 'compatibility'})

    def test_suite_policy_is_available_without_private_documents(self):
        import re
        from urllib.parse import unquote
        policy = SKILLS / 'arte-protocol/references/shared-policy.md'
        self.assertTrue(policy.is_file())
        for path in (SKILLS / name / 'SKILL.md' for name in SUITE_SKILLS):
            with self.subTest(skill=path.parent.name):
                text = path.read_text(encoding='utf-8')
                links = re.findall(r'\]\(([^)]+)\)', text)
                policy_links = [link for link in links if link.split('#')[0].endswith('shared-policy.md')]
                self.assertTrue(policy_links, 'ARTE integration must identify the shared policy')
                for link in policy_links:
                    self.assertEqual((path.parent / link.split('#')[0]).resolve(), policy.resolve())
        for path in suite_markdown():
            for link in re.findall(r'\]\(([^)]+)\)', path.read_text(encoding='utf-8')):
                target = unquote(link.split('#')[0].split('?')[0])
                if '://' in target or target.startswith('mailto:') or not target:
                    continue
                resolved = (path.parent / target).resolve()
                self.assertNotIn('adm', [part.lower() for part in resolved.parts], f'Private normative dependency in {path}')

    def test_orchestrator_routes_to_suite_specialists(self):
        import re
        entrypoint = SKILLS / 'arte-protocol/SKILL.md'
        links = re.findall(r'\]\(\.\./([^/]+)/SKILL\.md\)', entrypoint.read_text())
        specialists = set(SUITE_SKILLS) - {'arte-protocol'}
        self.assertEqual(set(links), specialists)
        for name in links:
            self.assertTrue((SKILLS / name / 'SKILL.md').is_file())

    def test_shared_rule_identifiers_resolve(self):
        import re
        policy = SKILLS / 'arte-protocol/references/shared-policy.md'
        declared = set(re.findall(r'^\| ((?:DATA|FILE|CODE|ENV|COMP)-\d{2}) \|', policy.read_text(), re.M))
        self.assertEqual(len(declared), 22)
        for path in suite_markdown():
            used = set(re.findall(r'\b(?:DATA|FILE|CODE|ENV|COMP|PROJ)-\d{2}\b', path.read_text(encoding='utf-8')))
            self.assertFalse(used - declared, f'Unknown identifiers in {path}: {used - declared}')

    def test_doctor_accepts_structure_without_private_workspace(self):
        from unittest.mock import patch
        self.scaffold()
        (self.root / '_quarto.yml').write_text('project:\n  type: book\n')
        (self.root / 'Article/one.qmd').write_text('# One')
        (self.root / 'Article/two.qmd').write_text('# Two')
        doctor = load('arte_doctor_fixture', DOCTOR)
        fake_version = subprocess.CompletedProcess(['quarto', '--version'], 0, stdout='test-version', stderr='')
        with patch.object(doctor.shutil, 'which', return_value='/test/tool'), patch.object(doctor.subprocess, 'run', return_value=fake_version):
            report = doctor.inspect_repository(self.root)
        self.assertFalse((self.root / 'Adm').exists())
        self.assertEqual(report['errors'], [])
        self.assertEqual(report['metadata']['yaml_validation'], 'passed')
        self.assertNotIn('Adm', report['architecture']['missing'])

    def test_scaffold_preserves_existing_files_and_is_repeatable(self):
        raw = self.root / 'Data/InputData/raw.csv'
        raw.parent.mkdir(parents=True)
        raw.write_bytes(b'x\n1\n')
        for rel in ['Data/README.md', 'Scripts/README.md', 'Output/README.md']:
            p = self.root / rel
            p.parent.mkdir(exist_ok=True)
            p.write_text('Author documentation', encoding='utf-8')
        self.scaffold()
        self.scaffold()
        self.assertEqual(raw.read_bytes(), b'x\n1\n')
        for rel in ['Data/README.md', 'Scripts/README.md', 'Output/README.md']:
            self.assertEqual((self.root / rel).read_text(), 'Author documentation')

    def test_classic_requires_language_before_creating_files(self):
        r = self.run_script(SCAFFOLD, '--track', 'classic', '--target-dir', self.root)
        self.assertNotEqual(r.returncode, 0)
        self.assertFalse((self.root / 'Data').exists())

    def test_classic_python_does_not_create_r_entrypoint(self):
        r = self.run_script(SCAFFOLD, '--track', 'classic', '--language', 'python', '--target-dir', self.root)
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertTrue((self.root / 'Scripts/run_all.py').exists())
        self.assertFalse((self.root / 'Scripts/run_all.R').exists())

    def test_classic_preserves_existing_entrypoint(self):
        p = self.root / 'Scripts/run_all.R'
        p.parent.mkdir()
        p.write_text('Author pipeline')
        r = self.run_script(SCAFFOLD, '--track', 'classic', '--language', 'python', '--target-dir', self.root)
        self.assertEqual(r.returncode, 0)
        self.assertEqual(p.read_text(), 'Author pipeline')
        self.assertFalse((p.parent / 'run_all.py').exists())

    def test_tier_detects_direct_multiline_variable_and_path_writes(self):
        cases = [
            'df.to_csv("Data/InputData/raw.csv")',
            'df.to_csv(\n "Data/InputData/raw.csv"\n)',
            'destination = "Data/InputData/raw.csv"\ndf.to_csv(destination)',
            'from pathlib import Path\nPath("Data/InputData/raw.csv").write_text("changed")',
            'from pathlib import Path\nroot = Path("Data") / "InputData"\n(root / "raw.csv").unlink()',
            'destination = "Data/InputData/raw.csv"\nopen(destination, mode="w")',
            'from pathlib import Path\nPath("Data/InputData/Metadata/../raw.csv").write_text("changed")',
            'open(file="Data/InputData/raw.csv", mode="w")',
            'from pathlib import Path\nPath("Data/InputData/raw.csv").rename("Data/AnalysisData/raw.csv")',
        ]
        for code in cases:
            with self.subTest(code=code):
                result = self.tier_case(code)
                self.assertEqual(result.returncode, 1, result.stdout + result.stderr)

    def test_tier_allows_reads_derived_outputs_and_metadata(self):
        code = 'from pathlib import Path\nPath("Data/InputData/raw.csv").read_text()\ndf.to_csv("Data/AnalysisData/clean.csv")\nPath("Data/InputData/Metadata/guide.md").write_text("documented")'
        result = self.tier_case(code)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)

    def test_tier_reports_unresolved_write(self):
        result = self.tier_case('df.to_csv(path_from_runtime)')
        self.assertEqual(result.returncode, 2, result.stdout)

    def test_tier_scans_notebook_cells(self):
        code = {'metadata': {'kernelspec': {'language': 'python'}}, 'cells': [{'cell_type': 'code', 'source': ['destination = "Data/InputData/raw.csv"\n', 'df.to_csv(destination)']}]}
        result = self.tier_case(json.dumps(code), '.ipynb')
        self.assertEqual(result.returncode, 1, result.stdout)

    def test_tier_scans_multiline_r_and_here_paths(self):
        code = 'readr::write_csv(\n df,\n here::here("Data", "InputData", "raw.csv")\n)'
        result = self.tier_case(code, '.R')
        self.assertEqual(result.returncode, 1, result.stdout + result.stderr)

    def test_doctor_rejects_invalid_yaml(self):
        self.scaffold()
        (self.root / 'Adm').mkdir()
        (self.root / '_quarto.yml').write_text('project: [unterminated\n')
        r = self.run_script(DOCTOR, '--json')
        report = json.loads(r.stdout)
        self.assertNotEqual(r.returncode, 0)
        self.assertEqual(report['metadata']['yaml_validation'], 'failed')
        self.assertIn('NOT ASSESSED', report['publication_readiness'])

    def test_doctor_missing_structure_is_not_success(self):
        r = self.run_script(DOCTOR, '--json')
        self.assertEqual(r.returncode, 1)
        self.assertTrue(json.loads(r.stdout)['errors'])

    def staged(self, name, content):
        self.git('init', '-q')
        p = self.root / name
        p.write_bytes(content)
        self.git('add', '--', name)
        return p

    def test_git_rejects_env_variant_and_redacts_value(self):
        secret = 'synthetic_credential_123456789'
        self.staged('.env.production', ('API_TOKEN=' + secret).encode())
        r = self.run_script(GIT, '--check-staged')
        self.assertEqual(r.returncode, 1, r.stdout)
        self.assertNotIn(secret, r.stdout + r.stderr)

    def test_git_flags_synthetic_personal_data_in_index(self):
        self.staged('survey.csv', b'id,email\n1,synthetic@example.invalid\n')
        r = self.run_script(GIT, '--check-staged')
        self.assertEqual(r.returncode, 1, r.stdout)
        self.assertNotIn('synthetic@example.invalid', r.stdout)

    def test_git_checks_index_size_after_working_file_shrinks(self):
        p = self.staged('data with spaces.csv', b'0' * (51 * 1024 * 1024))
        p.write_bytes(b'tiny')
        r = self.run_script(GIT, '--check-staged')
        self.assertEqual(r.returncode, 1, r.stdout)
        self.assertIn('Indexed blob exceeds', r.stdout)

    def test_git_inspects_index_content_not_working_copy(self):
        p = self.staged('settings.txt', b'TOKEN=synthetic_credential_123456789\n')
        p.write_text('clean')
        r = self.run_script(GIT, '--check-staged')
        self.assertEqual(r.returncode, 1, r.stdout)

    def test_git_safe_file_name_with_spaces_passes(self):
        self.staged('analysis notes.txt', b'Ordinary prose.')
        r = self.run_script(GIT, '--check-staged')
        self.assertEqual(r.returncode, 0, r.stdout + r.stderr)

    def test_git_reports_incomplete_binary_scan(self):
        self.staged('image.bin', b'\x00\x01\x02')
        r = self.run_script(GIT, '--check-staged')
        self.assertEqual(r.returncode, 2, r.stdout)

    def test_git_ignore_audit_verifies_rules(self):
        self.git('init', '-q')
        p = self.root / '.gitignore'
        p.write_text('')
        self.assertEqual(self.run_script(GIT, '--audit-repo').returncode, 1)
        p.write_text('.Renviron\n.env\n.env.*\n.venv/\n.quarto/\ndocker/cache/\n')
        self.assertEqual(self.run_script(GIT, '--audit-repo').returncode, 0)

    def test_git_failure_is_not_reported_as_no_staged_files(self):
        self.assertEqual(self.run_script(GIT, '--check-staged').returncode, 2)




if __name__ == '__main__':
    unittest.main()
