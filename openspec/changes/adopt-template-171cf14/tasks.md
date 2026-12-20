# Adopt the shared delivery workflow
Strand: {"name":"Adopt template 171cf14","kind":"change","state":"done","headline":"The shared workflow and project checks passed locally and in GitHub Actions.","headline_at":"2026-12-20T21:12:49Z","chat_id":"codex://threads/01a29312-a524-7ab2-a098-7cebaf6565c3","chat_name":"app.dev.template - ReDev"}

## Outcome
Resume work from one compact record and detect incomplete handoffs without duplicating status files or replacing project safeguards.

## Acceptance
- [x] The actual planning adapters, status parser, hooks and CI resolver support the four-section record.
- [x] Product rules and existing project checks remain intact.
- [x] GitHub CI passes on the implementation commit.

## Scope
Adopt app.dev-template@171cf1433bd5a760f3c811fdf49f6bcdf19b8c40 from PR 7 on an isolated codex/adopt-template-171cf14 worktree from b078a9ed58f1a56110dc06f67f7f7cd6c2872d25. Leave existing local work with its owners. No deployment.

## Verification
Confirmed the integration base and active .git-hooks.

- Test: ./gradlew build exit 0
- JDK 25, Gradle 9.2.1 and 34 JUnit tests passed. Gradle reported a future Gradle 10 compatibility warning.
- All five workflow suites from openspec-gate.yml passed, plus the focus, authority fixture, read-only views, cleanup and outcome smoke checks.
- Verified YAML, TOML, procedure links and template comparison. The actual pre-commit hook refused a frozen legacy write. Product sources and hook files are unchanged.
- Independent review found outdated state and handoff instructions. Aligned them with the read-only aliases and indexed record.
- GitHub Actions passed for 76e1f6b0c059723c58c162e224da3b530fa2b006 in the [adoption PR](https://github.com/zhmitt/mittelalter-mod/pull/23). Runs [50680503356](https://github.com/zhmitt/mittelalter-mod/actions/runs/50680503356), [50680503413](https://github.com/zhmitt/mittelalter-mod/actions/runs/50680503413), [50680449615](https://github.com/zhmitt/mittelalter-mod/actions/runs/50680449615).
- Publication requires successful checks on the final PR head. The PR retains the merge result.

## Next
None.
