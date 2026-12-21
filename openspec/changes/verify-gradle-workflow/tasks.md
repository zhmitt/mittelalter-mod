# Verify the Gradle workflow
Strand: {"name":"Verify the Gradle workflow","kind":"change","state":"done","headline":"Local verification and all GitHub checks passed.","headline_at":"2026-12-21T14:42:55Z","chat_id":"codex://threads/01a29312-a524-7ab2-a098-7cebaf6565c3","chat_name":"app.dev.template - ReDev","branch":"codex/verify-gradle-workflow"}

## Outcome
Make the documented setup match the existing mod and GitHub build so contributors can run the same tests without starting a game client.

## Acceptance
- [x] Confirm the JDK version, test source path and generated report against the actual Gradle project.
- [x] Build the JAR on the current upstream workflow without reintroducing older workflow files.
- [x] Verify product and workflow checks on GitHub.

## Verification
- No local-only product commits or changes in the original checkout. The build, wrapper and source tree are unchanged from b8f839b to 9cbe6f0.
- OpenJDK 25.0.2 and Gradle 9.2.1 passed test and build offline. The XML reports contained 34 tests, zero skips and zero failures. Verified the HTML report and mittelalter-0.1.0-rc.1.jar.
- All five workflow suites passed. Gradle reported existing deprecations for Gradle 10. Client gameplay and server GameTests were outside this build check.
- [PR #24](https://github.com/zhmitt/mittelalter-mod/pull/24) passed [Gradle PR build](https://github.com/zhmitt/mittelalter-mod/actions/runs/50824849837) plus [push build](https://github.com/zhmitt/mittelalter-mod/actions/runs/50824825368) and [workflow checks](https://github.com/zhmitt/mittelalter-mod/actions/runs/50824849589) at 0e5a446. Merge requires a green rerun on the final head.

## Next
None.
