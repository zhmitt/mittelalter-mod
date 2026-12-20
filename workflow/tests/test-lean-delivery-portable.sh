#!/usr/bin/env bash

set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
fail() { echo "FAIL: $*" >&2; exit 1; }

for claim in 'Only active writers reserve resources.' 'Workflow-Checkpoint: <id>' 'Workflow-Complete: <id>'; do
  grep -Fq "$claim" "$repo_root/AGENTS.md" || fail "missing governance claim: $claim"
done
must_word='MUST'
if grep -Fqi "Main Session **${must_word} delegate**" "$repo_root/AGENTS.md" ||
  grep -Fqi "${must_word} delegate each" "$repo_root/AGENTS.md"; then
  fail 'unconditional delegation wording remains in AGENTS.md'
fi
hard_gate_prefix='This gate is intentionally'
missing_agent_reason='no Plan or Explore'
if grep -Fqi "${hard_gate_prefix} hard" "$repo_root/.claude/hooks/gate-edit.sh" ||
  grep -Eiq "Reason:[[:space:]]+${missing_agent_reason}" "$repo_root/.claude/hooks/gate-edit.sh"; then
  fail 'edit hook still hard-gates solely on prior sub-agent evidence'
fi
grep -Fq '## Always-required compact core' "$repo_root/workflow/templates/worker-handoff.md" ||
  fail 'worker handoff lacks the actual compact core template'
for adapter in \
  .claude/commands/opsx/apply.md \
  .codex/skills/openspec-apply/SKILL.md \
  .gemini/skills/openspec-apply/SKILL.md; do
  grep -Fq 'openspec/changes/<id>/tasks.md' "$repo_root/$adapter" || fail "adapter drift: $adapter"
done

exec python3 - "$repo_root" <<'PY'
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

source = Path(sys.argv[1])
with tempfile.TemporaryDirectory() as directory:
    root = Path(directory)
    (root / 'workflow/scripts').mkdir(parents=True)
    for name in ('phase-status', 'tasks-sync', 'session-close', 'post-impl-prepare', 'milestone-sync', 'milestone-check'):
        shutil.copy2(source / f'workflow/scripts/{name}.sh', root / f'workflow/scripts/{name}.sh')
    base = '''## Outcome
Useful work.
## Acceptance
- [ ] Actual acceptance remains open.
## Scope
Only this fixture.
## Tasks
- [ ] Finish the actual scope.
## Verification
- Test: focused verification pending
## Next
Run the focused fixture check after the recorded operation finishes.
'''
    for name, state in [('active', 'active_write'), ('wait', 'external_wait'), ('parked', 'parked')]:
        path = root / f'openspec/changes/{name}/tasks.md'
        path.parent.mkdir(parents=True)
        path.write_text(f'Orchestration: {state}\n' + base)
    # Historical material is readable, never a source of current state.
    (root / 'workflow/state').mkdir()
    (root / 'workflow/state/status.md').write_text('- Change: active\n- Orchestration: external_wait\n')
    (root / 'workflow/state/task-registry.md').write_text('deliberately stale historical summary\n')
    old = root / 'openspec/changes/archive/closed/tasks.md'
    old.parent.mkdir(parents=True)
    old.write_text('historical malformed record')
    def snapshot():
        return {str(p.relative_to(root)): hashlib.sha256(p.read_bytes()).hexdigest() for p in root.rglob('*') if p.is_file()}
    before = snapshot()
    def run(name, *args):
        r = subprocess.run([str(root / f'workflow/scripts/{name}.sh'), *args], cwd=root, capture_output=True, text=True)
        assert r.returncode == 0, r.stdout + r.stderr
        return r.stdout
    for name, expected in [('active', 'active_write'), ('wait', 'external_wait'), ('parked', 'parked')]:
        value = json.loads(run('phase-status', '--change', name, '--format', 'json'))
        assert value['state'] == expected, value
        assert not value['complete'], value
    overview = json.loads(run('tasks-sync', '--json'))
    assert [x['change'] for x in overview] == ['active', 'parked', 'wait']
    assert json.loads(run('tasks-sync', '--check', '--json')) == overview
    assert run('tasks-sync', '--dry-run') == run('tasks-sync')
    for name in ('session-close', 'post-impl-prepare', 'milestone-sync', 'milestone-check'):
        assert json.loads(run(name, '--change', 'active', '--json'))['state'] == 'active_write'
    refused = subprocess.run([str(root / 'workflow/scripts/milestone-sync.sh'), '--summary', 'legacy'],
                             cwd=root, capture_output=True, text=True)
    assert refused.returncode != 0 and 'tasks.md' in refused.stderr
    assert snapshot() == before, 'A derived view rewrote current or historical state'
print('PASS: one current state source, explicit overview, read-only views and no historical prerequisites')
PY
