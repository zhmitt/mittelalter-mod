# Workflow Governance

## Requirements

### Requirement: Canonical workflow contract
The repository SHALL define its workflow contract in `AGENTS.md`, `openspec/`, and `workflow/`.

#### Scenario: Adapter file exists
- **WHEN** a tool-specific file such as `CLAUDE.md`, `GEMINI.md`, `.claude/`, `.gemini/`, or `.codex/` is present
- **THEN** it SHALL behave as an adapter to the canonical layers
- **AND** it SHALL NOT be the only source of a mandatory workflow rule

### Requirement: Spec-first for non-trivial work
The repository SHALL require an OpenSpec change for non-trivial work.

#### Scenario: Non-trivial change is proposed
- **WHEN** a change introduces new behavior, design changes, or cross-cutting updates
- **THEN** it SHALL create or update an OpenSpec change before implementation begins

#### Scenario: Trivial maintenance is proposed
- **WHEN** a change is a typo-only fix, comment-only fix, or tiny bug restoration
- **THEN** the owner SHALL use the same compact record without a separate proposal

### Requirement: Bounded non-production chains use environment-scoped authority
The workflow SHALL allow one environment-scoped authorization envelope for a
bounded Sandbox, Dev or Staging operation chain. The envelope SHALL name the
authoritative target identity, allowed chain, candidate-resolution rule,
test-data bound, invariants, exclusions, and stop condition. A source branch or
provider UI label alone SHALL NOT identify the target environment. An envelope
SHALL NOT authorize Production, IAM/secret or permission changes, real payment,
public communication, irreversible work, new or unbounded cost, or material
scope expansion; it SHALL NOT expand native platform approval boundaries.

#### Scenario: Derived Staging prerequisite
- **GIVEN** a valid envelope for one named Staging target
- **AND** a canonical push, CI result, configuration repair, deploy and smoke
  test are listed as dependent steps
- **WHEN** one listed prerequisite becomes necessary
- **THEN** the orchestrator SHALL execute it without conversational re-approval
- **AND** SHALL preserve Production, IAM/secret, payment, public, irreversible,
  cost and scope-expansion exclusions

#### Scenario: Native external-write boundary rejects a listed step
- **GIVEN** a listed non-production write is rejected by the runtime or provider
- **WHEN** the target and effect remain unchanged
- **THEN** the orchestrator SHALL report at most one consolidated capability
  mismatch
- **AND** SHALL NOT issue serial conversational confirmations for that step

### Requirement: Human gates and external waits stay minimal
The workflow SHALL reserve `needs_martin` for a genuine human-only input
or judgment and SHALL keep a `waiting` monitor terminally quiet. A
scope/over-engineering audit SHALL be read-only and SHALL NOT create work or
mutate workflow state by itself.

#### Scenario: Inbox code is required for a bounded smoke test
- **GIVEN** a valid non-production envelope permits the smoke test
- **AND** the next value exists only in a human-controlled inbox
- **WHEN** the code is needed
- **THEN** the state SHALL become `needs_martin`
- **AND** the request SHALL name only that human input

#### Scenario: CI is pending
- **GIVEN** a monitor has an authoritative CI operation identifier
- **WHEN** the operation remains pending
- **THEN** it SHALL not emit periodic narrative updates
- **AND** it SHALL notify its owner only at a terminal state, timeout, or
  required genuine human input

#### Scenario: Scope audit finds non-critical supporting work
- **GIVEN** the audit can classify the work as `park`
- **WHEN** it completes its read-only assessment
- **THEN** it SHALL report the classification without creating a task or
  changing a change state

## Lean delivery requirements

### Requirement: Outcome precedence and compact change memory

The workflow SHALL treat observable acceptance as primary and keep a change
compact. Scope, decisions and detailed tasks are optional.

#### Scenario: Supporting ceremony is not causally required
- **WHEN** a report, registry field, review, delegation, or evidence artifact has
  no causal relation to acceptance or a concrete high-risk gate
- **THEN** it is derived, deferred, parked, or omitted rather than blocking the
  outcome

### Requirement: Decisions invalidate by dependency

An explicit in-scope user decision SHALL remain reusable for dependent
reversible work until an attested dependency changes, scope is exceeded, or a
genuine human-only judgment remains.

#### Scenario: Unrelated metadata is missing
- **WHEN** metadata required only for a later Production control is absent
- **THEN** unrelated implementation and non-production verification continue

### Requirement: Slice-proportional risk and delegation

Risk, evidence, and delegation SHALL be selected for the changed vertical slice.
The Main MAY deliver a bounded slice directly and SHALL delegate only for useful
parallel ownership, specialized capability, or required independent judgment.

#### Scenario: Small reversible slice
- **WHEN** a slice is isolated, reversible, and carries no concrete high-risk gate
- **THEN** one targeted check and a coherent breadcrumb are sufficient

### Requirement: Ownership follows actual writing

Only an active writer SHALL consume writing capacity.

#### Scenario: Preserved unfinished work
- **WHEN** incomplete work is parked or waiting without an active writer
- **THEN** it does not consume a writing lane

### Requirement: Scope reset replaces the critical path

After the bounded failed-approach or unplanned-fix threshold, the workflow SHALL
replace the superseded active critical path with the smallest acceptance path
and park historical/supporting work.

#### Scenario: Supporting work spawns supporting work
- **WHEN** the next supporting step does not materially move acceptance closer
- **THEN** the active scope is reset rather than expanded

### Requirement: Worker handoffs are conditional

A worker handoff SHALL require only the compact delivery core and SHALL add
capability, authority, environment, Claim Release, visible-task, outcome-guard,
or findings extensions only when their named trigger applies.

#### Scenario: Local bounded handoff
- **WHEN** no external capability, rescope, checkpoint, or visible task is involved
- **THEN** omitted extension fields are treated as not applicable

### Requirement: One owning record
Every strand including a small fix or release SHALL use one tasks.md with the
Strand header, Outcome, Acceptance checkboxes, Verification and Next. Scope,
Tasks and design material are optional. An unfinished handoff requires Blocker.
The header describes the work. Project describes a separate lifecycle.
Older records remain readable and adopt the header on their next owned update.

#### Scenario: Ordinary progress
- **WHEN** a coherent slice is saved
- **THEN** cheap staged safety checks SHALL apply
- **AND** no proposal/design/verification/report/status/registry/NEXT bundle,
  role telemetry, full suite or completion approval SHALL be inferred.

### Requirement: Actual evidence and effect gates
The integration owner SHALL verify agreed behavior on the exact relevant
candidate, reuse unchanged valid results and retain applicable independent
review, positive/negative evidence, target/authority/integrity/recovery controls.
Production, IAM/secrets, real payment, public communication, irreversible work,
new/unbounded cost, scope expansion and push/merge SHALL require explicit authority.
Native controls and product-specific professional/legal rules SHALL remain binding.

#### Scenario: Documentation changes without runtime dependency change
- **WHEN** only a supporting description changes
- **THEN** valid unchanged behavior evidence MAY be reused
- **AND** time/identity-bound and changed-dependency checks SHALL still apply.

### Requirement: Exact ownership and continuation
Main SHALL own integration and the shared index. Parallel writes SHALL have
disjoint files/resources. Existing dirty/staged work and pending operations SHALL
be preserved. Wait/parked work SHALL NOT freeze unrelated product delivery.

#### Scenario: External operation ends
- **WHEN** its single quiet bounded observer returns a terminal result
- **THEN** the continuation owner SHALL perform the authorized next action or
  record the exact blocker and resume trigger
- **AND** monitor termination SHALL NOT imply accepted delivery.

### Requirement: Smallest causal scope
New findings SHALL default to follow-up unless causally necessary for current
acceptance or concrete safety. A material reset SHALL replace superseded scope
in the owning record without another critical path or mandatory reset platform.

#### Scenario: Repeated unsuccessful approach
- **WHEN** two approaches fail, two unplanned fixes occur or three commits bring
  no acceptance progress
- **THEN** the owner SHALL reconsider the simplest path before adding machinery.
