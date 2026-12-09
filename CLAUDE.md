# Claude Code Adapter

Use this file only as a thin entrypoint.

Canonical project rules live in:

- `AGENTS.md`
- `openspec/`
- `workflow/`

When working in Claude Code:

1. read `AGENTS.md`
2. inspect relevant artifacts in `openspec/`
3. use `.claude/commands/opsx/` or `.claude/agents/` only as adapters
4. use `workflow/scripts/` for deterministic checks and state updates

Do not treat this file as the source of process truth.

## Completion

Use actual connected-entrypoint evidence and applicable product/effect checks. The read-only change-done helper is optional; explicit Workflow-Complete commits check their indexed record without a prior manual call. Ordinary saves never imply completion. The Bash Git-bypass safety guard remains active.
