#!/usr/bin/env python3
"""Check the isolated proof sources and actual compilation/replay evidence."""
from pathlib import Path
import hashlib
import json
import re
import subprocess
import sys

root = Path(__file__).resolve().parents[1]
allowed = {'propext', 'Classical.choice', 'Quot.sound'}
target = 'FixedLevelFaithful.fixed_level_target_of_quantitative_maynard'
packaging_commit = 'a894ab652654189e072bf582ffb5167d799e875c'
review_commit = '7e68dcda685b774c8b26d635eadc74e3e00c1a47'
# These files can change as the repository and its CI evolve. Their original
# checksums still apply to the historical package at packaging_commit.
repository_metadata = {
    'README.md',
    'CITATION.cff',
    '.github/workflows/verify-archive.yml',
    '.github/workflows/verify-lean.yml',
    'scripts/verify_submission.py',
}


def git_output(*args):
    return subprocess.check_output(['git', '-C', root, *args])


def verify_historical_reports():
    archived = git_output(
        'ls-tree', '-r', '--name-only', review_commit, '--', 'reports/historical'
    ).decode().splitlines()
    current = {
        str(path.relative_to(root))
        for path in (root / 'reports/historical').rglob('*') if path.is_file()
    }
    assert archived and current == set(archived), 'historical report inventory'
    for name in archived:
        assert (root / name).read_bytes() == git_output('show', f'{review_commit}:{name}'), name


def audited_source(name):
    """Match the historical bytes or the mechanical Palomar port of those bytes."""
    current = (root / name).read_bytes()
    if name.endswith('.lean') and current.startswith(b'module\n\n'):
        original = git_output('show', f'{packaging_commit}:{name}')
        if name.startswith('audit/'):
            expected = b'module\n\n' + original
        else:
            imports = list(re.finditer(rb'^import .+\n', original, re.M))
            prefix = original[:imports[0].start()]
            header = b''.join(b'public ' + match[0] for match in imports)
            body = original[imports[-1].end():]
            body = re.sub(rb'^def ', b'@[expose] def ', body, flags=re.M)
            expected = b'module\n\n' + header + b'\npublic section\n'
            expected += (b'\n' + prefix if prefix else b'') + body
        assert current == expected, name
        return original
    if name == 'lakefile.toml' and (root / 'comparator.json').is_file():
        palomar_targets = b'\n[[lean_lib]]\nname = "Challenge"\n\n[[lean_lib]]\nname = "Solution"\n'
        assert current.endswith(palomar_targets), name
        return current.removesuffix(palomar_targets)
    return current


def sources():
    manifest_path = 'review/SOURCE_MANIFEST.json'
    manifest_bytes = (root / manifest_path).read_bytes()
    assert manifest_bytes == git_output('show', f'{packaging_commit}:{manifest_path}'), manifest_path
    manifest = json.loads(manifest_bytes)['sha256']
    for name, digest in manifest.items():
        data = (git_output('show', f'{packaging_commit}:{name}')
                if name in repository_metadata else audited_source(name))
        assert hashlib.sha256(data).hexdigest() == digest, name
    verify_historical_reports()
    originals = json.loads((root / 'review/ORIGINAL_PROOF_HASHES.json').read_text())
    order = json.loads((root / 'review/MODULE_ORDER.json').read_text())
    assert set(originals) == {m + '.lean' for m in order}
    for name, digest in originals.items():
        data = audited_source(name)
        assert hashlib.sha256(data).hexdigest() == digest, name
        source = data.decode()
        source = re.sub(r'/-.*?-/', '', source, flags=re.S)
        source = re.sub(r'--[^\n]*', '', source)
        assert not re.search(r'\b(sorry|admit|axiom|native_decide)\b|exact\?', source), name
        for line in source.splitlines():
            if line.startswith('import '):
                for module in line.split()[1:]:
                    assert module == 'Mathlib' or module in order[:order.index(name[:-5])], module
    assert not list(root.glob('AlphaOne*'))
    print('PASS: all 24 proof bodies match the archive, import closure acyclic, dependency pins and historical reports intact')

def axiom_reports(text):
    result = {}
    for name, value in re.findall(r"'([^']+)' depends on axioms:\s*\[([^\]]*)\]", text, re.S):
        value = re.sub(r'\.\{[^}]*\}', '', value)
        result[name] = [v.strip() for v in value.split(',') if v.strip()]
    return result

def results():
    sources()
    logs = root / 'reports/verification'
    for name in ['lean_version', 'lake_version', 'source_check', 'dependencies', 'build',
                 'statement_audit', 'all_axioms', 'export', 'kernel_replay']:
        text = (logs / (name + '.log')).read_text()
        assert text.rstrip().endswith('EXIT_CODE=0'), name
        assert not re.search(r'error(?:\(|:)|sorryAx', text), name
    assert 'version 4.35.0' in (logs / 'lean_version.log').read_text()
    statement = (logs / 'statement_audit.log').read_text()
    assert set(axiom_reports(statement)[target]) == allowed
    assert 'UNIVERSE_PARAMETERS: []' in statement
    assert len(re.findall(r'BINDER\[\d+\]', statement)) == 6
    assert statement.count('binderInfo=Lean.BinderInfo.default') == 6
    expected = json.loads((root / 'review/EXPECTED_AXIOMS.json').read_text())
    actual = axiom_reports((logs / 'all_axioms.log').read_text())
    assert set(actual) == set(expected)
    for name, axioms in expected.items():
        assert set(actual[name]) == set(axioms) <= allowed, name
    replay = (logs / 'kernel_replay.log').read_text()
    assert 'Lean default kernel accepts the solution' in replay
    export = json.loads((logs / 'proof_export_audit.json').read_text())
    assert set(export['axiom_records']) == allowed
    assert export['final_theorem_record'] == {'kind': 'thm', 'has_value': True}
    assert export['maynard_proposition_record'] == {'kind': 'def', 'has_value': True}
    result = {
        'status': 'PASS', 'unchanged_local_proof_modules': 24,
        'canonical_axiom_reports_checked': len(actual), 'main_theorem': target,
        'explicit_external_mathematical_hypotheses': ['FixedLevelFaithful.QuantitativeMaynardRequired'],
        'kernel_axioms': sorted(allowed), 'implicit_theorem_hypotheses': [],
        'new_clean_project_compilation': True, 'new_kernel_proof_replay': True,
        'unconditional_machine_verification_claimed': False,
        'scope': 'Original fixed-level theorem for all integer k>=1 and real 0<alpha<1; all ties, exact quotients, cofinally unbounded jumps.',
    }
    (logs / 'SUMMARY.json').write_text(json.dumps(result, indent=2) + '\n')
    print('PASS: fresh clean compilation, complete types, all axiom reports and kernel replay')
    print('Maynard is an explicit hypothesis; no unconditional machine verification is claimed')

def archive():
    sources()
    logs = root / 'reports/historical'
    for name in ['lake_build', 'declaration_evidence', 'statement_audit', 'kernel_replay']:
        text = (logs / (name + '.log')).read_text()
        assert text.rstrip().endswith('EXIT_CODE=0'), name
        assert not re.search(r'error(?:\(|:)|sorryAx', text), name
    assert 'CLEAN_CHECK_SCRIPT_EXIT_CODE=0' in (logs / 'clean_build.log').read_text()
    assert 'version 4.35.0' in (logs / 'lean_version.log').read_text()
    assert (logs / 'mathlib_revision.log').read_text().strip() == '56a005855ea17e0b0958f73ec801ae140b0a1679'
    expected = json.loads((root / 'review/EXPECTED_AXIOMS.json').read_text())
    actual = axiom_reports((logs / 'declaration_evidence.log').read_text())
    assert set(actual) == set(expected)
    for name, required in expected.items():
        assert set(actual[name]) == set(required) <= allowed, name
    statement = (logs / 'statement_audit.log').read_text()
    assert set(axiom_reports(statement)[target]) == allowed
    assert 'UNIVERSE_PARAMETERS: []' in statement
    assert len(re.findall(r'BINDER\[\d+\]', statement)) == 6
    assert statement.count('binderInfo=Lean.BinderInfo.default') == 6
    assert 'Lean default kernel accepts the solution' in (logs / 'kernel_replay.log').read_text()
    export = json.loads((logs / 'proof_export_audit.json').read_text())
    assert set(export['axiom_records']) == allowed
    assert export['final_theorem_record'] == {'kind': 'thm', 'has_value': True}
    assert export['maynard_proposition_record'] == {'kind': 'def', 'has_value': True}
    result = {
        'status': 'PASS',
        'purpose': 'Validate the isolated proofs against the historical verification archive',
        'source_identity_checks_date': '2026-11-21',
        'compilation_and_kernel_replay_evidence_date': '2026-10-25',
        'mathematical_sources_matching_archived_proof_bodies': 24,
        'canonical_axiom_reports_checked': len(actual),
        'main_theorem': target,
        'explicit_external_mathematical_hypotheses': ['FixedLevelFaithful.QuantitativeMaynardRequired'],
        'implicit_theorem_hypotheses': [],
        'kernel_axioms': sorted(allowed),
        'archived_complete_compilation': 'PASS',
        'archived_kernel_replay': 'PASS',
        'additional_full_rebuild_completed_for_this_packaging': False,
        'unconditional_machine_verification_claimed': False,
        'note': 'Compilation and kernel replay summarized here are from the historical archive. The source check allows the Palomar module-system port.',
    }
    output = root / 'reports/verification/ARCHIVE_SUMMARY.json'
    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(json.dumps(result, indent=2) + '\n')
    print('PASS: archived proof bodies, historical compilation, exact types and kernel replay evidence')
    print('Compilation/replay evidence: 25 October; source and package checks: 21 November')

if __name__ == '__main__':
    {'sources': sources, 'results': results, 'archive': archive}[sys.argv[1]]()
